import Stripe from 'stripe'
import secret from '../../../config/secret'
import pool from '../../../db'
import { IProductDT } from '../product/product.interface'
import { ResultSetHeader } from 'mysql2'
import { IOrderRes, ISaveOrderUserInfo, IUserOrdersRes } from './order.interface'
import ApiError from '../../../errors/ApiError'

const stripe = new Stripe(secret.stripe_secret as string)

// create  payment intent
async function createPaymentIntentService(price: number) {
  const amount = price * 100
  try {
    const paymentIntent = await stripe.paymentIntents.create({
      currency: 'usd',
      amount: amount,
      payment_method_types: ['card'],
    })
    return paymentIntent.client_secret
  } catch (error) {
    console.error('Error in createPaymentIntentService:', error)
  }
}

// save order
async function saveOrderService(
  amount: number,
  paymentIntentId: string,
  products: IProductDT[],
  shipCost: string,
  status: string,
  userInfo: ISaveOrderUserInfo
) {
  try {
    const [result] = await pool.query<ResultSetHeader>(
      `INSERT INTO orders 
       (amount, payment_intent_id, products, shipCost, status, username, user_id, company, state, country, address, city, zip_code, phone, email, order_note) 
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [
        amount,
        paymentIntentId,
        JSON.stringify(products),
        shipCost,
        status,
        userInfo.username,
        userInfo.userId,
        userInfo.company || null,
        userInfo.state,
        userInfo.country,
        userInfo.address,
        userInfo.city,
        userInfo.zipCode,
        userInfo.phone,
        userInfo.email,
        userInfo.orderNote || null,
      ]
    )

    return {
      orderId: result.insertId,
      ...result,
    }
  } catch (error) {
    console.error('Error in saveOrderService:', error)
    throw new ApiError(500, 'Error in saveOrderService')
  }
}

// get order by id
async function getOrderByIdService(orderId: string): Promise<IOrderRes | null> {
  try {
    const [rows] = await pool.query<IOrderRes[]>(
      `SELECT * FROM orders WHERE id = ?`,
      [orderId]
    )

    if (rows.length > 0) {
      return rows[0] // Return the first row (since IDs are unique)
    } else {
      return null // Return null if no order is found
    }
  } catch (error) {
    console.error('Error fetching order:', error)
    throw new ApiError(500, 'Could not fetch order')
  }
}


async function getOrderByUserService (userId:string)  {
  try {

    // Total number of documents (orders)
    const totalDocQuery = `SELECT COUNT(*) AS total FROM orders WHERE user_id = ?`;
    const [[totalDocResult]] = await pool.execute<IUserOrdersRes[]>(totalDocQuery, [userId]);
    const totalDoc = totalDocResult.total;

    // Total pending order count and sum
    const totalPendingQuery = `
      SELECT COUNT(*) AS count, SUM(amount) AS total 
      FROM orders 
      WHERE status = 'pending' AND user_id = ?
    `;
    const [[totalPendingOrder]] = await pool.execute<IUserOrdersRes[]>(totalPendingQuery, [userId]);

    // Total processing order count and sum
    const totalProcessingQuery = `
      SELECT COUNT(*) AS count, SUM(amount) AS total 
      FROM orders 
      WHERE status = 'processing' AND user_id = ?
    `;
    const [[totalProcessingOrder]] = await pool.execute<IUserOrdersRes[]>(totalProcessingQuery, [userId]);

    // Total delivered order count and sum
    const totalDeliveredQuery = `
      SELECT COUNT(*) AS count, SUM(amount) AS total 
      FROM orders 
      WHERE status = 'delivered' AND user_id = ?
    `;
    const [[totalDeliveredOrder]] = await pool.execute<IUserOrdersRes[]>(totalDeliveredQuery, [userId]);

    // Query for paginated orders
    const ordersQuery = `
      SELECT * FROM orders 
      WHERE user_id = ? 
      ORDER BY id DESC
    `;
    const [orders] = await pool.execute<IOrderRes[]>(ordersQuery, [userId]);

    // Sending response
    return {
      orders:orders.map((order)=>{
        return {
          id:order.id,
          amount:order.amount,
          products:order.products,
          status:order.status,
          username:order.username,
          user_id:order.user_id,
          email:order.email,
          createdAt:order.created_at,
        }
      }),
      pending: totalPendingOrder.count || 0,
      processing: totalProcessingOrder.count || 0,
      delivered: totalDeliveredOrder.count || 0,
      totalDoc,
    };
  } catch (error) {
    console.log(error, 'error');	
  }
};

export const OrderService = {
  createPaymentIntentService,
  saveOrderService,
  getOrderByIdService,
  getOrderByUserService,
}

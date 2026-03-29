import { Request, Response } from 'express';
import { OrderService } from './order.service';
import sendResponse from '../../shared/sendResponse';
import httpStatus from 'http-status';

// create payment intent controller
async function createPaymentIntent(req: Request, res: Response) {
  const { amount } = req.body;
  const result = await OrderService.createPaymentIntentService(parseInt(amount));
  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Payment intent generated successfully!',
    data: result,
  })
}

// save order controller
async function saveOrder(req: Request, res: Response) {
  const { amount, paymentIntentId, products,shipCost,status,userInfo } = req.body
  const result = await OrderService.saveOrderService(
    amount,
    paymentIntentId,
    products,
    shipCost,
    status,
    userInfo
  )
  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Order saved successfully!',
    data: result,
  })
}

// get order by id controller
async function getOrderById(req: Request, res: Response) {
  const orderId = req.params.id;
  const result = await OrderService.getOrderByIdService(orderId)
  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Order get successfully!',
    data: result,
  })
}

// get user orders 
async function getOrderByUser(req: Request, res: Response) {
  const userId = req?.user?.id;
  const result = await OrderService.getOrderByUserService(userId);
  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Orders get successfully!',
    data: result,
  })
}

export const OrderController = {
  createPaymentIntent,
  saveOrder,
  getOrderById,
  getOrderByUser,
}

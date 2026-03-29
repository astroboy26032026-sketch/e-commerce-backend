import express from 'express';
import { OrderController } from './order.controller';
import auth from '../../../middleware/auth';
const router = express.Router();

router.post('/create-payment-intent',OrderController.createPaymentIntent);
router.post('/save-order',OrderController.saveOrder);
router.get('/user-orders',auth(),OrderController.getOrderByUser);
router.get('/order-by-id/:id',OrderController.getOrderById);


export const OrderRoutes = router; 
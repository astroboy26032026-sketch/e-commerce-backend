import express from 'express';
import { UsersController } from './user.controller';
import auth from '../../../middleware/auth';

const router = express.Router();

router.post('/register',UsersController.userRegister);
router.post('/login',UsersController.userLogin);
router.patch('/update-profile/:id',UsersController.updateUser);
router.post('/change-password',auth(),UsersController.changePassword);

export const UserRoutes = router; 
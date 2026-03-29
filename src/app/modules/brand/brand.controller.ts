import httpStatus from 'http-status';
import { Request, Response } from 'express';
import sendResponse from "../../shared/sendResponse";
import catchAsync from '../../shared/createAsync';
import pool from '../../../db';

// add brand
const createBrand = catchAsync(async (req: Request, res: Response) => {
  const {name,description,slug,status } = req.body;
  // Get the uploaded file's filename if available
  const image = req.file?.filename ? req.file.filename : null;

  const sql = 'INSERT INTO brands (name, image, description,slug,status) VALUES (?, ?, ?, ?, ?)';
  // Insert the category into the database
  const [result] = await pool.execute(sql, [name, image, description,slug,status]);
  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Brand created successfully!',
    data: result,
  });
});

// get brands
const getAllBrands = catchAsync(async (req: Request, res: Response) => {
  const sql = 'SELECT * FROM brand';
  const [result] = await pool.execute(sql);
  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Brands retrieved successfully!',
    data: result,
  });
});


export const BrandController = {
  createBrand,
  getAllBrands,
};
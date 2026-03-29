import httpStatus from 'http-status';
import { Request, Response } from 'express';
import sendResponse from '../../shared/sendResponse';
import catchAsync from '../../shared/createAsync';
import pool from '../../../db';
import { Category, CategoryRow } from './category.interface';

// add category
const createCategory = catchAsync(async (req: Request, res: Response) => {
  const { title, slug, status, parentId,image } = req.body
  // const image = req.file?.filename ? req.file.filename : null
  const parent_id = parentId ? Number(parentId) : null

  const sql =
    'INSERT INTO Category (title,parentId,image,slug,status) VALUES (?, ?, ?, ?, ?)'
  // Insert the category into the database
  const [result] = await pool.execute(sql, [
    title,
    parent_id,
    image,
    slug,
    status,
  ])
  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Category created successfully!',
    data: result,
  })
})
// get category
/* const getCategories = catchAsync(async (req: Request, res: Response) => {
  const sql = `
    SELECT 
    c1.id AS categoryId,
    c1.title AS categoryTitle,
    c1.slug,
    c1.image AS categoryImage,
    c2.id AS subcategoryId,
    c2.title AS subcategoryTitle,
  FROM 
    Category c1
  LEFT JOIN 
    Category c2 ON c1.id = c2.parentId
  `;

  const [rows] = await pool.query<CategoryRow[]>(sql);
  
  const categoriesMap: { [key: number]: Category } = {};
  const subcategoryIds = new Set<number>();

  rows.forEach(row => {
    const categoryId = row.categoryId;
    // Initialize the parent category if it hasn't been already
    if (!categoriesMap[categoryId]) {
      categoriesMap[categoryId] = {
        id: categoryId,
        title: row.categoryTitle,
        slug: row.slug,
        image: row.categoryImage,
        subcategories: [],
      };
    }
    // Only add subcategories if they exist and are not the same as the main category
    if (
      row.subcategoryId !== null &&
      row.subcategoryTitle !== null &&
      row.subcategoryId !== categoryId &&  // Check to avoid adding the same category
      row.subcategoryTitle !== row.categoryTitle // Check to avoid adding the same title
    ) {
      categoriesMap[categoryId].subcategories.push({
        id: row.subcategoryId,
        title: row.subcategoryTitle,
      });
      subcategoryIds.add(row.subcategoryId);
    }
  });

  const categories = Object.values(categoriesMap);

  // Ensure all categories are included
  const finalCategories = categories.filter(
    category => !subcategoryIds.has(category.id) || category.subcategories.length > 0
  );

  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Categories retrieved successfully!',
    data: finalCategories,
  });
});
 */

const getCategories = catchAsync(async (req: Request, res: Response) => {
  const sql = `
    SELECT 
      c1.id AS categoryId,
      c1.title AS categoryTitle,
      c1.slug,
      c1.image AS categoryImage,
      c2.id AS subcategoryId,
      c2.title AS subcategoryTitle,
      (SELECT COUNT(*) FROM product p WHERE p.parent_category_id = c1.id) AS parentProductCount,  -- Count products for the main category
      (SELECT COUNT(*) FROM product p WHERE p.category_id = c2.id) AS subcategoryProductCount  -- Count products for the subcategory
    FROM 
      category c1
    LEFT JOIN 
      category c2 ON c1.id = c2.parentId
    GROUP BY 
      c1.id, c2.id
  `;

  const [rows] = await pool.query<CategoryRow[]>(sql);

  const categoriesMap: { [key: number]: Category } = {};
  const subcategoryIds = new Set<number>();

  rows.forEach(row => {
    const categoryId = row.categoryId;
    // Initialize the parent category if it hasn't been already
    if (!categoriesMap[categoryId]) {
      categoriesMap[categoryId] = {
        id: categoryId,
        title: row.categoryTitle,
        slug: row.slug,
        image: row.categoryImage,
        subcategories: [],
        productCount: row.parentProductCount // Count of products in the main category
      };
    }

    // Only add subcategories if they exist and are not the same as the main category
    if (
      row.subcategoryId !== null &&
      row.subcategoryTitle !== null &&
      row.subcategoryId !== categoryId &&  // Check to avoid adding the same category
      row.subcategoryTitle !== row.categoryTitle // Check to avoid adding the same title
    ) {
      categoriesMap[categoryId].subcategories.push({
        id: row.subcategoryId,
        title: row.subcategoryTitle,
        productCount: row.subcategoryProductCount // Count of products in the subcategory
      });
      subcategoryIds.add(row.subcategoryId);
    }
  });

  const categories = Object.values(categoriesMap);

  // Ensure all categories are included
  const finalCategories = categories.filter(
    category => !subcategoryIds.has(category.id) || category.subcategories.length > 0
  );

  sendResponse(res, {
    statusCode: httpStatus.OK,
    success: true,
    message: 'Categories retrieved successfully!',
    data: finalCategories,
  });
});



export const CategoryController = {
  createCategory,
  getCategories,
}

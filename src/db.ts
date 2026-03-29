/**
 * db.ts - MySQL connection pool
 *
 * Sử dụng mysql2/promise với connection pool để tái sử dụng kết nối.
 * Tối đa 10 connections đồng thời (connectionLimit: 10).
 * Cấu hình DB được đọc từ biến môi trường qua config/secret.ts
 */
import mysql from 'mysql2/promise';
import secret from './config/secret';

const pool = mysql.createPool({
  host: secret.db_host,
  user: secret.db_user_name,
  password: secret.db_password,
  database: secret.db_name,
  waitForConnections: true, // Chờ kết nối thay vì báo lỗi khi pool đầy
  connectionLimit: 10,       // Số connection tối đa
  queueLimit: 0,             // Không giới hạn hàng chờ (0 = unlimited)
});

export const checkConnection = async () => {
  try {
    const connection = await pool.getConnection();
    connection.release();
    console.log('Database connection successfully');
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  } catch (err:any) {
    console.error('Database connection failed:', err.message);
  }
};

export default pool;


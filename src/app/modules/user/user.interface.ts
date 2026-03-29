import { RowDataPacket } from "mysql2";

export type IUser = {
  id: number;
  email: string;
  username: string;
  role: 'admin' | 'user'; 
  password: string;
};


export type IUserRow = IUser & RowDataPacket

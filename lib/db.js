import mysql from "mysql2/promise";

export const db = await mysql.createPool({
  host: process.env.DB_HOST || "localhost",
  user: process.env.DB_USER || "rohmat",
  password: process.env.DB_PASS || "bismillah",
  database: process.env.DB_NAME || "tugas_rohmat",
});

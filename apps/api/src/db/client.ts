import { drizzle } from 'drizzle-orm/mysql2'
import mysql from 'mysql2/promise'
import { env } from '../env'
import * as schema from './schema'

const pool = mysql.createPool({
  uri: env.DATABASE_URL,
  ssl: env.DB_SSL === 'true' ? { rejectUnauthorized: false } : undefined,
})

export const db = drizzle(pool, { schema, mode: 'default' })
export { pool }

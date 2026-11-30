import { mysqlEnum, mysqlTable, text, timestamp, boolean, varchar } from 'drizzle-orm/mysql-core'

export const userRoleEnum = mysqlEnum('role', ['ADMIN', 'TU', 'GURU', 'KEPSEK'])

export const user = mysqlTable('user', {
  id: varchar('id', { length: 191 }).primaryKey(),
  name: text('name').notNull(),
  email: varchar('email', { length: 191 }).notNull().unique(),
  emailVerified: boolean('email_verified').notNull().default(false),
  image: text('image'),
  role: mysqlEnum('role', ['ADMIN', 'TU', 'GURU', 'KEPSEK']).notNull().default('ADMIN'),
  createdAt: timestamp('created_at').notNull().defaultNow(),
  updatedAt: timestamp('updated_at').notNull().defaultNow(),
})

export const session = mysqlTable('session', {
  id: varchar('id', { length: 191 }).primaryKey(),
  expiresAt: timestamp('expires_at').notNull(),
  token: varchar('token', { length: 191 }).notNull().unique(),
  createdAt: timestamp('created_at').notNull().defaultNow(),
  updatedAt: timestamp('updated_at').notNull().defaultNow(),
  ipAddress: text('ip_address'),
  userAgent: text('user_agent'),
  userId: varchar('user_id', { length: 191 }).notNull(),
})

export const account = mysqlTable('account', {
  id: varchar('id', { length: 191 }).primaryKey(),
  accountId: text('account_id').notNull(),
  providerId: text('provider_id').notNull(),
  userId: varchar('user_id', { length: 191 }).notNull(),
  accessToken: text('access_token'),
  refreshToken: text('refresh_token'),
  idToken: text('id_token'),
  accessTokenExpiresAt: timestamp('access_token_expires_at'),
  refreshTokenExpiresAt: timestamp('refresh_token_expires_at'),
  scope: text('scope'),
  password: text('password'),
  createdAt: timestamp('created_at').notNull().defaultNow(),
  updatedAt: timestamp('updated_at').notNull().defaultNow(),
})

export const verificationToken = mysqlTable('verification_token', {
  id: varchar('id', { length: 191 }).primaryKey(),
  identifier: text('identifier').notNull(),
  token: varchar('token', { length: 191 }).notNull().unique(),
  expiresAt: timestamp('expires_at').notNull(),
  createdAt: timestamp('created_at').notNull().defaultNow(),
  updatedAt: timestamp('updated_at').notNull().defaultNow(),
})

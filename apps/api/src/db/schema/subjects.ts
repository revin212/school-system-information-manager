import { mysqlEnum, mysqlTable, text, timestamp, varchar } from 'drizzle-orm/mysql-core'

export const subjects = mysqlTable('subjects', {
  id: varchar('id', { length: 191 }).primaryKey(),
  kode: varchar('kode', { length: 64 }).notNull().unique(),
  nama: text('nama').notNull(),
  status: mysqlEnum('status', ['aktif', 'nonaktif']).notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

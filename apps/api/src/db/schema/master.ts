import { mysqlEnum, mysqlTable, text, timestamp, varchar } from 'drizzle-orm/mysql-core'

export const majors = mysqlTable('majors', {
  id: varchar('id', { length: 191 }).primaryKey(),
  kode: varchar('kode', { length: 64 }).notNull().unique(),
  nama: text('nama').notNull(),
  status: mysqlEnum('status', ['aktif', 'nonaktif']).notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const classes = mysqlTable('classes', {
  id: varchar('id', { length: 191 }).primaryKey(),
  nama: varchar('nama', { length: 191 }).notNull().unique(),
  tingkat: mysqlEnum('tingkat', ['X', 'XI', 'XII']).notNull(),
  jurusanId: varchar('jurusan_id', { length: 191 }),
  status: mysqlEnum('status', ['aktif', 'nonaktif']).notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const academicYears = mysqlTable('academic_years', {
  id: varchar('id', { length: 191 }).primaryKey(),
  nama: varchar('nama', { length: 191 }).notNull().unique(),
  status: mysqlEnum('status', ['aktif', 'nonaktif']).notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

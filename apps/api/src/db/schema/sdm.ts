import { mysqlEnum, mysqlTable, text, timestamp, varchar } from 'drizzle-orm/mysql-core'

export const employees = mysqlTable('employees', {
  id: varchar('id', { length: 191 }).primaryKey(),
  nip: varchar('nip', { length: 64 }).notNull().unique(),
  nama: text('nama').notNull(),
  tipe: mysqlEnum('tipe', ['guru', 'karyawan']).notNull(),
  noHp: varchar('no_hp', { length: 32 }).notNull(),
  email: varchar('email', { length: 191 }),
  status: mysqlEnum('status', ['aktif', 'cuti', 'nonaktif']).notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const students = mysqlTable('students', {
  id: varchar('id', { length: 191 }).primaryKey(),
  nis: varchar('nis', { length: 64 }).notNull().unique(),
  nama: text('nama').notNull(),
  kelasId: varchar('kelas_id', { length: 191 }),
  jurusanId: varchar('jurusan_id', { length: 191 }),
  noHp: varchar('no_hp', { length: 32 }),
  status: mysqlEnum('status', ['aktif', 'cuti', 'nonaktif']).notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

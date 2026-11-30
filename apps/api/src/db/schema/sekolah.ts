import { mysqlEnum, mysqlTable, text, timestamp, boolean, varchar } from 'drizzle-orm/mysql-core'

export const schoolIdentity = mysqlTable('school_identity', {
  id: varchar('id', { length: 191 }).primaryKey(),
  namaSekolah: text('nama_sekolah').notNull(),
  npsn: varchar('npsn', { length: 32 }).notNull(),
  jenjang: mysqlEnum('jenjang', ['sd', 'smp', 'sma']).notNull(),
  alamat: text('alamat').notNull(),
  provinsi: text('provinsi').notNull(),
  kota: text('kota').notNull(),
  email: varchar('email', { length: 191 }).notNull(),
  telepon: varchar('telepon', { length: 32 }).notNull(),
  logoDataUrl: text('logo_data_url'),
  statusAktif: boolean('status_aktif').notNull(),
  terverifikasi: boolean('terverifikasi').notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

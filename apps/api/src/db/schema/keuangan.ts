import { mysqlEnum, mysqlTable, text, int, timestamp, varchar } from 'drizzle-orm/mysql-core'

export const sppInvoices = mysqlTable('spp_invoices', {
  id: varchar('id', { length: 191 }).primaryKey(),
  siswaId: varchar('siswa_id', { length: 191 }).notNull(),
  kelasId: varchar('kelas_id', { length: 191 }),
  bulan: varchar('bulan', { length: 16 }).notNull(),
  jatuhTempo: varchar('jatuh_tempo', { length: 32 }).notNull(),
  nominal: int('nominal').notNull(),
  dibayar: int('dibayar').notNull(),
  status: mysqlEnum('status', ['lunas', 'belum_lunas', 'terlambat']).notNull(),
  lunasPada: timestamp('lunas_pada'),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const sppPayments = mysqlTable('spp_payments', {
  id: varchar('id', { length: 191 }).primaryKey(),
  invoiceId: varchar('invoice_id', { length: 191 }).notNull(),
  siswaId: varchar('siswa_id', { length: 191 }).notNull(),
  metode: mysqlEnum('metode', ['tunai', 'transfer_bank', 'e_wallet', 'qris']).notNull(),
  dibayarPada: timestamp('dibayar_pada').notNull(),
  nominal: int('nominal').notNull(),
  catatan: text('catatan'),
  dibuatPada: timestamp('dibuat_pada').notNull(),
})

export const payrollSlips = mysqlTable('payroll_slips', {
  id: varchar('id', { length: 191 }).primaryKey(),
  periode: varchar('periode', { length: 16 }).notNull(),
  pegawaiId: varchar('pegawai_id', { length: 191 }).notNull(),
  gajiPokok: int('gaji_pokok').notNull(),
  tunjangan: int('tunjangan').notNull(),
  potongan: int('potongan').notNull(),
  total: int('total').notNull(),
  status: mysqlEnum('status', ['draft', 'diproses', 'dibayar']).notNull(),
  dibayarPada: timestamp('dibayar_pada'),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

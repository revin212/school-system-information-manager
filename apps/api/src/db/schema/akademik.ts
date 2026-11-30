import { mysqlEnum, mysqlTable, text, int, timestamp, date, unique, varchar } from 'drizzle-orm/mysql-core'

export const teachingSlots = mysqlTable('teaching_slots', {
  id: varchar('id', { length: 191 }).primaryKey(),
  guruId: varchar('guru_id', { length: 191 }).notNull(),
  hari: mysqlEnum('hari', ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu']).notNull(),
  mulai: varchar('mulai', { length: 16 }).notNull(),
  selesai: varchar('selesai', { length: 16 }).notNull(),
  keterangan: text('keterangan').notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const schedules = mysqlTable('schedules', {
  id: varchar('id', { length: 191 }).primaryKey(),
  tahunAkademikId: varchar('tahun_akademik_id', { length: 191 }).notNull(),
  kelasId: varchar('kelas_id', { length: 191 }).notNull(),
  hari: mysqlEnum('hari', ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu']).notNull(),
  mulai: varchar('mulai', { length: 16 }).notNull(),
  selesai: varchar('selesai', { length: 16 }).notNull(),
  mapelId: varchar('mapel_id', { length: 191 }).notNull(),
  guruId: varchar('guru_id', { length: 191 }).notNull(),
  ruang: text('ruang').notNull(),
  status: mysqlEnum('status', ['aktif', 'bentrok']).notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const administrativeSchedules = mysqlTable('administrative_schedules', {
  id: varchar('id', { length: 191 }).primaryKey(),
  tanggal: date('tanggal', { mode: 'string' }).notNull(),
  jam: varchar('jam', { length: 32 }).notNull(),
  judul: text('judul').notNull(),
  lokasi: text('lokasi').notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const gradeCategories = mysqlTable('grade_categories', {
  id: varchar('id', { length: 191 }).primaryKey(),
  tahunAkademikId: varchar('tahun_akademik_id', { length: 191 }).notNull(),
  kelasId: varchar('kelas_id', { length: 191 }).notNull(),
  mapelId: varchar('mapel_id', { length: 191 }).notNull(),
  nama: text('nama').notNull(),
  bobot: int('bobot').notNull(),
  keterangan: text('keterangan'),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const gradeEntries = mysqlTable('grade_entries', {
  id: varchar('id', { length: 191 }).primaryKey(),
  tahunAkademikId: varchar('tahun_akademik_id', { length: 191 }).notNull(),
  kelasId: varchar('kelas_id', { length: 191 }).notNull(),
  mapelId: varchar('mapel_id', { length: 191 }).notNull(),
  siswaId: varchar('siswa_id', { length: 191 }).notNull(),
  status: mysqlEnum('status', ['draft', 'published']).notNull(),
  dibuatPada: timestamp('dibuat_pada').notNull(),
  diubahPada: timestamp('diubah_pada').notNull(),
})

export const gradeScores = mysqlTable(
  'grade_scores',
  {
    id: varchar('id', { length: 191 }).primaryKey(),
    gradeEntryId: varchar('grade_entry_id', { length: 191 }).notNull(),
    categoryId: varchar('category_id', { length: 191 }).notNull(),
    score: int('score'),
  },
  (t) => ({
    uniq: unique().on(t.gradeEntryId, t.categoryId),
  }),
)

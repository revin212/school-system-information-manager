-- ============================================================================
-- School Information Manager - MySQL Schema + Seed Data (cPanel phpMyAdmin)
-- ============================================================================
-- 1. Create a MySQL database & user in cPanel -> Manage My Databases.
-- 2. Open phpMyAdmin, select that database, go to the "SQL" tab,
--    and paste/import this entire file.
-- ============================================================================

CREATE TABLE IF NOT EXISTS `subjects` (
  `id` varchar(191) NOT NULL,
  `kode` varchar(64) NOT NULL,
  `nama` text NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subjects_kode_unique` (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user` (
  `id` varchar(191) NOT NULL,
  `name` text NOT NULL,
  `email` varchar(191) NOT NULL,
  `email_verified` boolean NOT NULL DEFAULT false,
  `image` text,
  `role` enum('ADMIN','TU','GURU','KEPSEK') NOT NULL DEFAULT 'ADMIN',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `account` (
  `id` varchar(191) NOT NULL,
  `account_id` text NOT NULL,
  `provider_id` text NOT NULL,
  `user_id` varchar(191) NOT NULL,
  `access_token` text,
  `refresh_token` text,
  `id_token` text,
  `access_token_expires_at` timestamp NULL DEFAULT NULL,
  `refresh_token_expires_at` timestamp NULL DEFAULT NULL,
  `scope` text,
  `password` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `session` (
  `id` varchar(191) NOT NULL,
  `expires_at` timestamp NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `ip_address` text,
  `user_agent` text,
  `user_id` varchar(191) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_token_unique` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `verification_token` (
  `id` varchar(191) NOT NULL,
  `identifier` text NOT NULL,
  `token` varchar(191) NOT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `verification_token_token_unique` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `academic_years` (
  `id` varchar(191) NOT NULL,
  `nama` varchar(191) NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `academic_years_nama_unique` (`nama`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `majors` (
  `id` varchar(191) NOT NULL,
  `kode` varchar(64) NOT NULL,
  `nama` text NOT NULL,
  `status` enum('aktif','nonaktif') NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `majors_kode_unique` (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `classes` (
  `id` varchar(191) NOT NULL,
  `nama` varchar(191) NOT NULL,
  `tingkat` enum('X','XI','XII') NOT NULL,
  `jurusan_id` varchar(191),
  `status` enum('aktif','nonaktif') NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `classes_nama_unique` (`nama`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `employees` (
  `id` varchar(191) NOT NULL,
  `nip` varchar(64) NOT NULL,
  `nama` text NOT NULL,
  `tipe` enum('guru','karyawan') NOT NULL,
  `no_hp` varchar(32) NOT NULL,
  `email` varchar(191),
  `status` enum('aktif','cuti','nonaktif') NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `employees_nip_unique` (`nip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `students` (
  `id` varchar(191) NOT NULL,
  `nis` varchar(64) NOT NULL,
  `nama` text NOT NULL,
  `kelas_id` varchar(191),
  `jurusan_id` varchar(191),
  `no_hp` varchar(32),
  `status` enum('aktif','cuti','nonaktif') NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `students_nis_unique` (`nis`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `administrative_schedules` (
  `id` varchar(191) NOT NULL,
  `tanggal` date NOT NULL,
  `jam` varchar(32) NOT NULL,
  `judul` text NOT NULL,
  `lokasi` text NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `grade_categories` (
  `id` varchar(191) NOT NULL,
  `tahun_akademik_id` varchar(191) NOT NULL,
  `kelas_id` varchar(191) NOT NULL,
  `mapel_id` varchar(191) NOT NULL,
  `nama` text NOT NULL,
  `bobot` int NOT NULL,
  `keterangan` text,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `grade_entries` (
  `id` varchar(191) NOT NULL,
  `tahun_akademik_id` varchar(191) NOT NULL,
  `kelas_id` varchar(191) NOT NULL,
  `mapel_id` varchar(191) NOT NULL,
  `siswa_id` varchar(191) NOT NULL,
  `status` enum('draft','published') NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `grade_scores` (
  `id` varchar(191) NOT NULL,
  `grade_entry_id` varchar(191) NOT NULL,
  `category_id` varchar(191) NOT NULL,
  `score` int,
  PRIMARY KEY (`id`),
  UNIQUE KEY `grade_scores_grade_entry_id_category_id_unique` (`grade_entry_id`, `category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `schedules` (
  `id` varchar(191) NOT NULL,
  `tahun_akademik_id` varchar(191) NOT NULL,
  `kelas_id` varchar(191) NOT NULL,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu') NOT NULL,
  `mulai` varchar(16) NOT NULL,
  `selesai` varchar(16) NOT NULL,
  `mapel_id` varchar(191) NOT NULL,
  `guru_id` varchar(191) NOT NULL,
  `ruang` text NOT NULL,
  `status` enum('aktif','bentrok') NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `teaching_slots` (
  `id` varchar(191) NOT NULL,
  `guru_id` varchar(191) NOT NULL,
  `hari` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu') NOT NULL,
  `mulai` varchar(16) NOT NULL,
  `selesai` varchar(16) NOT NULL,
  `keterangan` text NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `payroll_slips` (
  `id` varchar(191) NOT NULL,
  `periode` varchar(16) NOT NULL,
  `pegawai_id` varchar(191) NOT NULL,
  `gaji_pokok` int NOT NULL,
  `tunjangan` int NOT NULL,
  `potongan` int NOT NULL,
  `total` int NOT NULL,
  `status` enum('draft','diproses','dibayar') NOT NULL,
  `dibayar_pada` timestamp NULL DEFAULT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `spp_invoices` (
  `id` varchar(191) NOT NULL,
  `siswa_id` varchar(191) NOT NULL,
  `kelas_id` varchar(191),
  `bulan` varchar(16) NOT NULL,
  `jatuh_tempo` varchar(32) NOT NULL,
  `nominal` int NOT NULL,
  `dibayar` int NOT NULL,
  `status` enum('lunas','belum_lunas','terlambat') NOT NULL,
  `lunas_pada` timestamp NULL DEFAULT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `spp_payments` (
  `id` varchar(191) NOT NULL,
  `invoice_id` varchar(191) NOT NULL,
  `siswa_id` varchar(191) NOT NULL,
  `metode` enum('tunai','transfer_bank','e_wallet','qris') NOT NULL,
  `dibayar_pada` timestamp NOT NULL,
  `nominal` int NOT NULL,
  `catatan` text,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `school_identity` (
  `id` varchar(191) NOT NULL,
  `nama_sekolah` text NOT NULL,
  `npsn` varchar(32) NOT NULL,
  `jenjang` enum('sd','smp','sma') NOT NULL,
  `alamat` text NOT NULL,
  `provinsi` text NOT NULL,
  `kota` text NOT NULL,
  `email` varchar(191) NOT NULL,
  `telepon` varchar(32) NOT NULL,
  `logo_data_url` text,
  `status_aktif` boolean NOT NULL,
  `terverifikasi` boolean NOT NULL,
  `dibuat_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `diubah_pada` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- Seed Data
-- ============================================================================

INSERT IGNORE INTO `subjects` (`id`, `kode`, `nama`, `status`, `dibuat_pada`, `diubah_pada`) VALUES
('subj_1', 'MP-001', 'Matematika Dasar', 'aktif', NOW(), NOW()),
('subj_2', 'MP-002', 'Bahasa Indonesia', 'aktif', NOW(), NOW()),
('subj_3', 'MP-003', 'Pendidikan Agama Islam', 'nonaktif', NOW(), NOW()),
('subj_4', 'MP-004', 'Ilmu Pengetahuan Alam', 'aktif', NOW(), NOW());

INSERT IGNORE INTO `majors` (`id`, `kode`, `nama`, `status`, `dibuat_pada`, `diubah_pada`) VALUES
('maj_1', 'MIPA', 'Matematika & Ilmu Pengetahuan Alam', 'aktif', NOW(), NOW()),
('maj_2', 'IPS', 'Ilmu Pengetahuan Sosial', 'aktif', NOW(), NOW()),
('maj_3', 'BHS', 'Bahasa', 'nonaktif', NOW(), NOW());

INSERT IGNORE INTO `classes` (`id`, `nama`, `tingkat`, `jurusan_id`, `status`, `dibuat_pada`, `diubah_pada`) VALUES
('cls_1', 'X MIPA 1', 'X', 'maj_1', 'aktif', NOW(), NOW()),
('cls_2', 'XI IPS 2', 'XI', 'maj_2', 'aktif', NOW(), NOW()),
('cls_3', 'XII MIPA 1', 'XII', 'maj_1', 'aktif', NOW(), NOW());

INSERT IGNORE INTO `academic_years` (`id`, `nama`, `status`, `dibuat_pada`, `diubah_pada`) VALUES
('ay_1', '2023/2024', 'aktif', NOW(), NOW()),
('ay_2', '2022/2023', 'nonaktif', NOW(), NOW());

INSERT IGNORE INTO `employees` (`id`, `nip`, `nama`, `tipe`, `no_hp`, `email`, `status`, `dibuat_pada`, `diubah_pada`) VALUES
('emp_1', '198005122005011002', 'Siti Aminah, S.Pd', 'guru', '0812-3456-7890', 'siti.aminah@sekolah.sch.id', 'aktif', NOW(), NOW()),
('emp_2', '197508221998031005', 'Ahmad Budiarto, M.Kom', 'guru', '0856-7890-1234', 'ahmad.budiarto@sekolah.sch.id', 'aktif', NOW(), NOW()),
('emp_3', '199011152015042001', 'Budi Santoso', 'karyawan', '0813-4567-8901', 'budi.santoso@sekolah.sch.id', 'cuti', NOW(), NOW());

INSERT IGNORE INTO `students` (`id`, `nis`, `nama`, `kelas_id`, `jurusan_id`, `no_hp`, `status`, `dibuat_pada`, `diubah_pada`) VALUES
('stu_1', '2023001', 'Andi Wijaya', 'cls_2', 'maj_1', '0812-3344-5566', 'aktif', NOW(), NOW()),
('stu_2', '2023002', 'Budi Santoso', 'cls_3', 'maj_2', '0812-3456-7890', 'cuti', NOW(), NOW()),
('stu_3', '2023003', 'Citra Dewi', 'cls_1', 'maj_3', '0811-2222-3333', 'aktif', NOW(), NOW());

INSERT IGNORE INTO `teaching_slots` (`id`, `guru_id`, `hari`, `mulai`, `selesai`, `keterangan`, `dibuat_pada`, `diubah_pada`) VALUES
('ts_1', 'emp_2', 'Senin', '07:00', '08:30', 'Matematika Wajib — X MIPA 1', NOW(), NOW()),
('ts_2', 'emp_2', 'Kamis', '09:00', '10:30', 'Matematika — XII MIPA 1', NOW(), NOW()),
('ts_3', 'emp_1', 'Selasa', '07:00', '08:30', 'Fisika Dasar — XI IPS 2', NOW(), NOW());

INSERT IGNORE INTO `schedules` (`id`, `tahun_akademik_id`, `kelas_id`, `hari`, `mulai`, `selesai`, `mapel_id`, `guru_id`, `ruang`, `status`, `dibuat_pada`, `diubah_pada`) VALUES
('sch_1', 'ay_1', 'cls_1', 'Senin', '07:00', '08:30', 'subj_1', 'emp_2', 'R.101', 'aktif', NOW(), NOW()),
('sch_2', 'ay_1', 'cls_1', 'Rabu', '07:00', '08:30', 'subj_4', 'emp_1', 'R.101', 'bentrok', NOW(), NOW());

INSERT IGNORE INTO `administrative_schedules` (`id`, `tanggal`, `jam`, `judul`, `lokasi`, `dibuat_pada`, `diubah_pada`) VALUES
('adm_1', CURDATE(), '08:00', 'Rapat Evaluasi Kurikulum', 'Ruang Guru', NOW(), NOW()),
('adm_2', CURDATE(), '10:30', 'Pertemuan Orang Tua Siswa (X MIPA 1)', 'Aula Utama', NOW(), NOW()),
('adm_3', CURDATE(), '13:00', 'Pengecekan Fasilitas Laboratorium', 'Lab Biologi', NOW(), NOW());

INSERT IGNORE INTO `grade_categories` (`id`, `tahun_akademik_id`, `kelas_id`, `mapel_id`, `nama`, `bobot`, `keterangan`, `dibuat_pada`, `diubah_pada`) VALUES
('gc_1', 'ay_1', 'cls_1', 'subj_1', 'Tugas Harian', 30, 'Rata-rata 5 tugas', NOW(), NOW()),
('gc_2', 'ay_1', 'cls_1', 'subj_1', 'Ujian Tengah Semester', 30, 'Teori tertulis', NOW(), NOW()),
('gc_3', 'ay_1', 'cls_1', 'subj_1', 'Ujian Akhir Semester', 40, NULL, NOW(), NOW());

INSERT IGNORE INTO `grade_entries` (`id`, `tahun_akademik_id`, `kelas_id`, `mapel_id`, `siswa_id`, `status`, `dibuat_pada`, `diubah_pada`) VALUES
('ge_1', 'ay_1', 'cls_1', 'subj_1', 'stu_1', 'draft', NOW(), NOW()),
('ge_2', 'ay_1', 'cls_1', 'subj_1', 'stu_2', 'draft', NOW(), NOW());

INSERT IGNORE INTO `grade_scores` (`id`, `grade_entry_id`, `category_id`, `score`) VALUES
('ge_1_gc_1', 'ge_1', 'gc_1', 85),
('ge_1_gc_2', 'ge_1', 'gc_2', 88),
('ge_1_gc_3', 'ge_1', 'gc_3', 90),
('ge_2_gc_1', 'ge_2', 'gc_1', 78),
('ge_2_gc_2', 'ge_2', 'gc_2', 75),
('ge_2_gc_3', 'ge_2', 'gc_3', 82);

INSERT IGNORE INTO `spp_invoices` (`id`, `siswa_id`, `kelas_id`, `bulan`, `jatuh_tempo`, `nominal`, `dibayar`, `status`, `lunas_pada`, `dibuat_pada`, `diubah_pada`) VALUES
('sppinv_1', 'stu_1', 'cls_2', '2023-09', '2023-09-10', 250000, 250000, 'lunas', '2023-09-05 09:15:00', NOW(), NOW()),
('sppinv_2', 'stu_1', 'cls_2', '2023-10', '2023-10-10', 250000, 0, 'belum_lunas', NULL, NOW(), NOW()),
('sppinv_3', 'stu_2', 'cls_3', '2023-09', '2023-09-10', 300000, 0, 'terlambat', NULL, NOW(), NOW()),
('sppinv_4', 'stu_3', 'cls_1', '2023-11', '2023-11-10', 250000, 0, 'belum_lunas', NULL, NOW(), NOW());

INSERT IGNORE INTO `spp_payments` (`id`, `invoice_id`, `siswa_id`, `metode`, `dibayar_pada`, `nominal`, `catatan`, `dibuat_pada`) VALUES
('spppay_1', 'sppinv_1', 'stu_1', 'tunai', '2023-09-05 09:15:00', 250000, 'Pembayaran tepat waktu', '2023-09-05 09:15:00');

INSERT IGNORE INTO `payroll_slips` (`id`, `periode`, `pegawai_id`, `gaji_pokok`, `tunjangan`, `potongan`, `total`, `status`, `dibayar_pada`, `dibuat_pada`, `diubah_pada`) VALUES
('pay_1', '2023-11', 'emp_1', 4000000, 1500000, 200000, 5300000, 'dibayar', '2023-11-28 10:00:00', NOW(), NOW()),
('pay_2', '2023-11', 'emp_2', 4500000, 2000000, 0, 6500000, 'diproses', NULL, NOW(), NOW()),
('pay_3', '2023-11', 'emp_3', 3800000, 1000000, 200000, 4600000, 'draft', NULL, NOW(), NOW());

INSERT IGNORE INTO `school_identity` (`id`, `nama_sekolah`, `npsn`, `jenjang`, `alamat`, `provinsi`, `kota`, `email`, `telepon`, `logo_data_url`, `status_aktif`, `terverifikasi`, `dibuat_pada`, `diubah_pada`) VALUES
('school_1', 'SMA Negeri 1 Nusantara', '20234567', 'sma', 'Jl. Pendidikan No. 123, Kel. Suka Maju, Kec. Cerdas Bangsa', 'DKI Jakarta', 'Jakarta Selatan', 'info@sman1nusantara.sch.id', '(021) 555-0198', NULL, true, true, NOW(), NOW());

-- Better-Auth Demo Users (password for all: password1234)
INSERT IGNORE INTO `user` (`id`, `name`, `email`, `email_verified`, `role`, `created_at`, `updated_at`) VALUES
('usr_admin_1', 'Admin Utama', 'admin@sim.local', false, 'ADMIN', NOW(), NOW()),
('usr_tu_1', 'Admin TU', 'tu@sim.local', false, 'TU', NOW(), NOW()),
('usr_guru_1', 'Ibu Sari', 'guru@sim.local', false, 'GURU', NOW(), NOW()),
('usr_kepsek_1', 'Bapak Andi', 'kepsek@sim.local', false, 'KEPSEK', NOW(), NOW());

INSERT IGNORE INTO `account` (`id`, `account_id`, `provider_id`, `user_id`, `password`, `created_at`, `updated_at`) VALUES
('acc_admin_1', 'usr_admin_1', 'credential', 'usr_admin_1', '9621fe77fb27aef118574ccb3fcb2f6d:a868c00149b1b0292bbd289b8a6c01c04832a312bdbeefb27a099c62dd62964db76f588835e0bd95ede09f03d1b961c201fe9dcc6f6cc0e1df60073cda50f6f0', NOW(), NOW()),
('acc_tu_1', 'usr_tu_1', 'credential', 'usr_tu_1', '9621fe77fb27aef118574ccb3fcb2f6d:a868c00149b1b0292bbd289b8a6c01c04832a312bdbeefb27a099c62dd62964db76f588835e0bd95ede09f03d1b961c201fe9dcc6f6cc0e1df60073cda50f6f0', NOW(), NOW()),
('acc_guru_1', 'usr_guru_1', 'credential', 'usr_guru_1', '9621fe77fb27aef118574ccb3fcb2f6d:a868c00149b1b0292bbd289b8a6c01c04832a312bdbeefb27a099c62dd62964db76f588835e0bd95ede09f03d1b961c201fe9dcc6f6cc0e1df60073cda50f6f0', NOW(), NOW()),
('acc_kepsek_1', 'usr_kepsek_1', 'credential', 'usr_kepsek_1', '9621fe77fb27aef118574ccb3fcb2f6d:a868c00149b1b0292bbd289b8a6c01c04832a312bdbeefb27a099c62dd62964db76f588835e0bd95ede09f03d1b961c201fe9dcc6f6cc0e1df60073cda50f6f0', NOW(), NOW());

CREATE TABLE `subjects` (
	`id` varchar(191) NOT NULL,
	`kode` varchar(64) NOT NULL,
	`nama` text NOT NULL,
	`status` enum('aktif','nonaktif') NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `subjects_id` PRIMARY KEY(`id`),
	CONSTRAINT `subjects_kode_unique` UNIQUE(`kode`)
);
--> statement-breakpoint
CREATE TABLE `account` (
	`id` varchar(191) NOT NULL,
	`account_id` text NOT NULL,
	`provider_id` text NOT NULL,
	`user_id` varchar(191) NOT NULL,
	`access_token` text,
	`refresh_token` text,
	`id_token` text,
	`access_token_expires_at` timestamp,
	`refresh_token_expires_at` timestamp,
	`scope` text,
	`password` text,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `account_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `session` (
	`id` varchar(191) NOT NULL,
	`expires_at` timestamp NOT NULL,
	`token` varchar(191) NOT NULL,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()),
	`ip_address` text,
	`user_agent` text,
	`user_id` varchar(191) NOT NULL,
	CONSTRAINT `session_id` PRIMARY KEY(`id`),
	CONSTRAINT `session_token_unique` UNIQUE(`token`)
);
--> statement-breakpoint
CREATE TABLE `user` (
	`id` varchar(191) NOT NULL,
	`name` text NOT NULL,
	`email` varchar(191) NOT NULL,
	`email_verified` boolean NOT NULL DEFAULT false,
	`image` text,
	`role` enum('ADMIN','TU','GURU','KEPSEK') NOT NULL DEFAULT 'ADMIN',
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `user_id` PRIMARY KEY(`id`),
	CONSTRAINT `user_email_unique` UNIQUE(`email`)
);
--> statement-breakpoint
CREATE TABLE `verification_token` (
	`id` varchar(191) NOT NULL,
	`identifier` text NOT NULL,
	`token` varchar(191) NOT NULL,
	`expires_at` timestamp NOT NULL,
	`created_at` timestamp NOT NULL DEFAULT (now()),
	`updated_at` timestamp NOT NULL DEFAULT (now()),
	CONSTRAINT `verification_token_id` PRIMARY KEY(`id`),
	CONSTRAINT `verification_token_token_unique` UNIQUE(`token`)
);
--> statement-breakpoint
CREATE TABLE `academic_years` (
	`id` varchar(191) NOT NULL,
	`nama` varchar(191) NOT NULL,
	`status` enum('aktif','nonaktif') NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `academic_years_id` PRIMARY KEY(`id`),
	CONSTRAINT `academic_years_nama_unique` UNIQUE(`nama`)
);
--> statement-breakpoint
CREATE TABLE `classes` (
	`id` varchar(191) NOT NULL,
	`nama` varchar(191) NOT NULL,
	`tingkat` enum('X','XI','XII') NOT NULL,
	`jurusan_id` varchar(191),
	`status` enum('aktif','nonaktif') NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `classes_id` PRIMARY KEY(`id`),
	CONSTRAINT `classes_nama_unique` UNIQUE(`nama`)
);
--> statement-breakpoint
CREATE TABLE `majors` (
	`id` varchar(191) NOT NULL,
	`kode` varchar(64) NOT NULL,
	`nama` text NOT NULL,
	`status` enum('aktif','nonaktif') NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `majors_id` PRIMARY KEY(`id`),
	CONSTRAINT `majors_kode_unique` UNIQUE(`kode`)
);
--> statement-breakpoint
CREATE TABLE `employees` (
	`id` varchar(191) NOT NULL,
	`nip` varchar(64) NOT NULL,
	`nama` text NOT NULL,
	`tipe` enum('guru','karyawan') NOT NULL,
	`no_hp` varchar(32) NOT NULL,
	`email` varchar(191),
	`status` enum('aktif','cuti','nonaktif') NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `employees_id` PRIMARY KEY(`id`),
	CONSTRAINT `employees_nip_unique` UNIQUE(`nip`)
);
--> statement-breakpoint
CREATE TABLE `students` (
	`id` varchar(191) NOT NULL,
	`nis` varchar(64) NOT NULL,
	`nama` text NOT NULL,
	`kelas_id` varchar(191),
	`jurusan_id` varchar(191),
	`no_hp` varchar(32),
	`status` enum('aktif','cuti','nonaktif') NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `students_id` PRIMARY KEY(`id`),
	CONSTRAINT `students_nis_unique` UNIQUE(`nis`)
);
--> statement-breakpoint
CREATE TABLE `administrative_schedules` (
	`id` varchar(191) NOT NULL,
	`tanggal` date NOT NULL,
	`jam` varchar(32) NOT NULL,
	`judul` text NOT NULL,
	`lokasi` text NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `administrative_schedules_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `grade_categories` (
	`id` varchar(191) NOT NULL,
	`tahun_akademik_id` varchar(191) NOT NULL,
	`kelas_id` varchar(191) NOT NULL,
	`mapel_id` varchar(191) NOT NULL,
	`nama` text NOT NULL,
	`bobot` int NOT NULL,
	`keterangan` text,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `grade_categories_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `grade_entries` (
	`id` varchar(191) NOT NULL,
	`tahun_akademik_id` varchar(191) NOT NULL,
	`kelas_id` varchar(191) NOT NULL,
	`mapel_id` varchar(191) NOT NULL,
	`siswa_id` varchar(191) NOT NULL,
	`status` enum('draft','published') NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `grade_entries_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `grade_scores` (
	`id` varchar(191) NOT NULL,
	`grade_entry_id` varchar(191) NOT NULL,
	`category_id` varchar(191) NOT NULL,
	`score` int,
	CONSTRAINT `grade_scores_id` PRIMARY KEY(`id`),
	CONSTRAINT `grade_scores_grade_entry_id_category_id_unique` UNIQUE(`grade_entry_id`,`category_id`)
);
--> statement-breakpoint
CREATE TABLE `schedules` (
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
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `schedules_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `teaching_slots` (
	`id` varchar(191) NOT NULL,
	`guru_id` varchar(191) NOT NULL,
	`hari` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu') NOT NULL,
	`mulai` varchar(16) NOT NULL,
	`selesai` varchar(16) NOT NULL,
	`keterangan` text NOT NULL,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `teaching_slots_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `payroll_slips` (
	`id` varchar(191) NOT NULL,
	`periode` varchar(16) NOT NULL,
	`pegawai_id` varchar(191) NOT NULL,
	`gaji_pokok` int NOT NULL,
	`tunjangan` int NOT NULL,
	`potongan` int NOT NULL,
	`total` int NOT NULL,
	`status` enum('draft','diproses','dibayar') NOT NULL,
	`dibayar_pada` timestamp,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `payroll_slips_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `spp_invoices` (
	`id` varchar(191) NOT NULL,
	`siswa_id` varchar(191) NOT NULL,
	`kelas_id` varchar(191),
	`bulan` varchar(16) NOT NULL,
	`jatuh_tempo` varchar(32) NOT NULL,
	`nominal` int NOT NULL,
	`dibayar` int NOT NULL,
	`status` enum('lunas','belum_lunas','terlambat') NOT NULL,
	`lunas_pada` timestamp,
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `spp_invoices_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `spp_payments` (
	`id` varchar(191) NOT NULL,
	`invoice_id` varchar(191) NOT NULL,
	`siswa_id` varchar(191) NOT NULL,
	`metode` enum('tunai','transfer_bank','e_wallet','qris') NOT NULL,
	`dibayar_pada` timestamp NOT NULL,
	`nominal` int NOT NULL,
	`catatan` text,
	`dibuat_pada` timestamp NOT NULL,
	CONSTRAINT `spp_payments_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `school_identity` (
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
	`dibuat_pada` timestamp NOT NULL,
	`diubah_pada` timestamp NOT NULL,
	CONSTRAINT `school_identity_id` PRIMARY KEY(`id`)
);

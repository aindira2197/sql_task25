SELECT 
  tanggal,
  tanggal + INTERVAL 1 DAY AS hari_berikutnya,
  tanggal - INTERVAL 1 DAY AS hari_sebelumnya,
  tanggal + INTERVAL 1 WEEK AS minggu_depan,
  tanggal - INTERVAL 1 WEEK AS minggu_lalu,
  tanggal + INTERVAL 1 MONTH AS bulan_depan,
  tanggal - INTERVAL 1 MONTH AS bulan_lalu,
  tanggal + INTERVAL 1 YEAR AS tahun_depan,
  tanggal - INTERVAL 1 YEAR AS tahun_lalu,
  ADDDATE(tanggal, INTERVAL 1 DAY) AS hari_berikutnya_add,
  SUBDATE(tanggal, INTERVAL 1 DAY) AS hari_sebelumnya_sub,
  DATEDIFF(ADDDATE(tanggal, INTERVAL 1 YEAR), tanggal) AS selisih_tahun,
  TIMESTAMPDIFF(YEAR, tanggal, ADDDATE(tanggal, INTERVAL 1 YEAR)) AS selisih_tahun_timestamp
FROM 
  tanggal_table

SELECT 
  tanggal,
  STR_TO_DATE('2024-01-01', '%Y-%m-%d') AS format_tanggal,
  DATEDIFF(STR_TO_DATE('2024-01-01', '%Y-%m-%d'), tanggal) AS selisih_hari,
  TIMESTAMPDIFF(MONTH, tanggal, STR_TO_DATE('2024-01-01', '%Y-%m-%d')) AS selisih_bulan
FROM 
  tanggal_table

SELECT 
  tanggal,
  CASE 
    WHEN tanggal >= STR_TO_DATE('2024-01-01', '%Y-%m-%d') THEN 'Tahun 2024'
    WHEN tanggal >= STR_TO_DATE('2023-01-01', '%Y-%m-%d') THEN 'Tahun 2023'
    ELSE 'Sebelum Tahun 2023'
  END AS tahun_berdasarkan_tanggal
FROM 
  tanggal_table

SELECT 
  tanggal,
  ADDTIME(tanggal, '01:00:00') AS tambah_waktu,
  SUBTIME(tanggal, '01:00:00') AS kurang_waktu,
  MAKETIME(12, 30, 45) AS membuat_waktu
FROM 
  tanggal_table

SELECT 
  tanggal,
  DATE_FORMAT(tanggal, '%Y-%m-%d %H:%i:%s') AS format_waktu,
  DAYNAME(tanggal) AS nama_hari,
  DAYOFWEEK(tanggal) AS urutan_hari,
  QUARTER(tanggal) AS kuartal
FROM 
  tanggal_table

SELECT 
  tanggal,
  WEEKDAY(tanggal) AS hari_dalam_minggu,
  WEEK(tanggal) AS nomor_minggu,
  YEARWEEK(tanggal) AS nomor_tahun_minggu
FROM 
  tanggal_table

SELECT 
  tanggal,
  PERIOD_DIFF(202401, YEAR(tanggal)*100 + MONTH(tanggal)) AS selisih_bulan_period
FROM 
  tanggal_table

SELECT 
  tanggal,
  LAST_DAY(tanggal) AS tanggal_terakhir_bulan,
  MAKEDATE(YEAR(tanggal), 1) AS tanggal_pertama_tahun
FROM 
  tanggal_table

SELECT 
  tanggal,
  ADDDATE(LAST_DAY(tanggal), INTERVAL 1 DAY) AS tanggal_pertama_bulan_depan,
  SUBDATE(LAST_DAY(tanggal), INTERVAL 1 DAY) AS tanggal_terakhir_bulan_lalu
FROM 
  tanggal_table

SELECT 
  tanggal,
  ADDDATE(tanggal, INTERVAL 1 YEAR) AS tanggal_setahun_later,
  SUBDATE(tanggal, INTERVAL 1 YEAR) AS tanggal_setahun_sebelum
FROM 
  tanggal_table
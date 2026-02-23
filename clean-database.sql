-- ========================================
-- Clean Database and Add Student Data Only
-- ========================================

-- ลบข้อมูลทั้งหมด
DELETE FROM "tasks";

-- เพิ่มข้อมูลนักศึกษาเท่านั้น
INSERT INTO "tasks" (title, description) VALUES 
  ('นาย กิตติกร ชุ่มรัศมี', 'รหัสนักศึกษา: 6604101305');

-- ตรวจสอบข้อมูล
SELECT * FROM "tasks" ORDER BY "createdAt" DESC;

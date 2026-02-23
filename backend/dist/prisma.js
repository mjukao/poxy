"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.prisma = void 0;
// src/prisma.ts
require("dotenv/config"); // ให้ Prisma เห็น DATABASE_URL จาก .env
const client_1 = require("@prisma/client");
const adapter_pg_1 = require("@prisma/adapter-pg");
// สร้าง adapter ต่อ PostgreSQL ผ่าน DATABASE_URL
const adapter = new adapter_pg_1.PrismaPg({
    connectionString: process.env.DATABASE_URL,
});
// ใช้ global เดิมสำหรับ dev (nodemon reload แล้วไม่สร้าง client ซ้ำ)
const globalForPrisma = globalThis;
exports.prisma = globalForPrisma.prisma ??
    new client_1.PrismaClient({
        adapter, // ✅ สำคัญ: บอก Prisma ให้ใช้ adapter นี้
        log: ['query', 'info', 'warn', 'error'],
    });
if (process.env.NODE_ENV !== 'production') {
    globalForPrisma.prisma = exports.prisma;
}

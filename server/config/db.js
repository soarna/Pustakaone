/**
 * @fileoverview (i) package: config
 * @module config/db
 */
"use strict";
const mysql = require("mysql2/promise"); 

/**
 *  MySQL2
 * (g) Read Write ke database
 */
class DB {
  /** private */
  static #pool = null;

  /** (e) getPool — inisialisasi pool koneksi */
  static getPool() {
    // (d) if: pool hanya sekali
    if (!DB.#pool) {
      DB.#pool = mysql.createPool({
        host:            process.env.DB_HOST     || "localhost",
        user:            process.env.DB_USER     || "root",
        password:        process.env.DB_PASSWORD || "",
        database:        process.env.DB_NAME     || "pustakaone_db",
        connectionLimit: 10,
        charset:         "utf8mb4",
      });
    }
    return DB.#pool;
  }

  /** (e) query parameter*/
  static async query(sql, params = []) {
    const [rows] = await DB.getPool().execute(sql, params);
    return rows;
  }

  /** (e) testConnection */
  static async testConnection() {
    try   { await DB.query("SELECT 1"); return true; }
    catch (e) { console.error("[DB]", e.message); return false; }
  }
}

module.exports = DB;

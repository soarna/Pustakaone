/**
 * @fileoverview (i) package: server 
 * @module server/index
 */
"use strict";
const express = require("express");
const path    = require("path");
const DB      = require("./config/db");

const app  = express();
const PORT = process.env.PORT || 3000;

// CORS manual
app.use((req, res, next) => {
  res.setHeader("Access-Control-Allow-Origin",  "*");
  res.setHeader("Access-Control-Allow-Methods", "GET,POST,PUT,DELETE,OPTIONS");
  res.setHeader("Access-Control-Allow-Headers", "Content-Type,Authorization");
  if (req.method === "OPTIONS") return res.sendStatus(204);
  next();
});

// (j) express built-in middleware
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

const clientPath = path.join(__dirname, "../client");
app.use(express.static(clientPath));
app.use("/uploads", express.static(path.join(__dirname, "uploads")));

// (i) Routes 
app.use("/api/auth",  require("./routes/auth"));
app.use("/api/books", require("./routes/books"));
app.use("/api/users", require("./routes/users"));

/** (e) Health check endpoint */
app.get("/api/health", async (req, res) => {
  const ok = await DB.testConnection();
  res.json({ status: "ok", db: ok ? "connected" : "error" });
});

// Fallback ke SPA
app.get("*", (req, res) =>
  res.sendFile(path.join(clientPath, "index.html"))
);

app.listen(PORT, "0.0.0.0", async () => {
  const ok = await DB.testConnection();
  console.log(`\nPustakaOne berjalan di http://localhost:${PORT}`);
  console.log(`Client path: ${clientPath}`);
  console.log(ok ? "Database : Terhubung" : "Database : GAGAL — cek config/db.js");
});
```
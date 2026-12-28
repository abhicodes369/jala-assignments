// Local server for the assignment. Start with: node server.js
// It sends the files to the browser and reads the MySQL table for 4-mysql.html.
const http = require("http");
const fs = require("fs");
const path = require("path");

const PORT = process.env.PORT || 3000;
const types = {
  ".html": "text/html; charset=utf-8", ".css": "text/css", ".js": "text/javascript",
  ".json": "application/json", ".svg": "image/svg+xml", ".mp4": "video/mp4"
};

function sendJson(response, status, data) {
  response.writeHead(status, { "Content-Type": "application/json" });
  response.end(JSON.stringify(data));
}

async function getStudents(response) {
  let connection;
  try {
    const mysql = require("mysql2/promise");
    connection = await mysql.createConnection({
      host: process.env.DB_HOST || "localhost",
      port: process.env.DB_PORT || 3306,
      user: process.env.DB_USER || "root",
      password: process.env.DB_PASSWORD || "",
      database: "jala"
    });
    const [rows] = await connection.query("SELECT id, name, city, marks FROM students ORDER BY id");
    sendJson(response, 200, rows);
  } catch (error) {
    console.error(error.message);
    const reason = error.code === "MODULE_NOT_FOUND" ? "Run npm install first." : "Check that MySQL is running and that setup.sql was run.";
    sendJson(response, 500, { error: "Could not read the students table. " + reason });
  } finally {
    if (connection) connection.end().catch(() => {});
  }
}

function saveMessage(request, response) {
  let body = "";
  request.on("data", chunk => { body += chunk; });
  request.on("end", () => {
    try {
      sendJson(response, 201, { message: "Received by the server", received: JSON.parse(body) });
    } catch {
      sendJson(response, 400, { error: "The request is not valid JSON" });
    }
  });
}

function sendFile(request, response, address) {
  const file = path.join(__dirname, address === "/" ? "index.html" : address);
  // Only files inside this folder can be read
  if (!file.startsWith(__dirname + path.sep)) {
    response.writeHead(403).end("Not allowed");
    return;
  }
  fs.readFile(file, (error, content) => {
    if (error) {
      response.writeHead(404, { "Content-Type": "text/plain" });
      response.end("File not found");
      return;
    }
    response.writeHead(200, { "Content-Type": types[path.extname(file)] || "application/octet-stream" });
    response.end(content);
  });
}

http.createServer((request, response) => {
  let address;
  try {
    address = decodeURIComponent(request.url.split("?")[0]);
  } catch {
    response.writeHead(400).end("Bad address");
    return;
  }
  if (request.method === "GET" && address === "/api/students") getStudents(response);
  else if (request.method === "POST" && address === "/api/messages") saveMessage(request, response);
  else sendFile(request, response, address);
}).listen(PORT, "127.0.0.1", () => console.log("Open http://localhost:" + PORT));

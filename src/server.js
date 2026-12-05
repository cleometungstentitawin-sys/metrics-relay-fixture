"use strict";

const express = require("express");
const config = require("./config");

const app = express();

app.get("/health", (_req, res) => {
  res.json({ ok: true, service: config.serviceName });
});

app.get("/version", (_req, res) => {
  res.json({
    version: config.appVersion,
    logLevel: config.logLevel,
    upstreamTimeoutMs: config.upstreamTimeoutMs,
  });
});

function start() {
  const server = app.listen(config.port, () => {
    console.log(
      `${config.serviceName} listening on ${config.port} (${config.appVersion})`,
    );
  });
  return server;
}

if (require.main === module) {
  start();
}

module.exports = { app, start };
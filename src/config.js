"use strict";

/**
 * Runtime configuration for the metrics relay fixture.
 * Stabilization branch carries production-only tuning not yet on main.
 */
module.exports = {
  port: Number(process.env.PORT) || 3000,
  serviceName: "metrics-relay",
  appVersion: process.env.APP_VERSION || "1.4.0",
  upstreamTimeoutMs: Number(process.env.UPSTREAM_TIMEOUT_MS) || 5000,
  logLevel: process.env.LOG_LEVEL || "info",
};
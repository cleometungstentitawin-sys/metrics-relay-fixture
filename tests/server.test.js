"use strict";

const { describe, it } = require("node:test");
const assert = require("node:assert/strict");
const request = require("supertest");
const { app } = require("../src/server");

describe("metrics relay", () => {
  it("health returns ok", async () => {
    const res = await request(app).get("/health");
    assert.equal(res.status, 200);
    assert.equal(res.body.ok, true);
  });

  it("version exposes fixture metadata", async () => {
    const res = await request(app).get("/version");
    assert.equal(res.status, 200);
    assert.ok(res.body.version);
  });
});
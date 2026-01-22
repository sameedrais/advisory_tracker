// axios-proxy.js (final production wrapper)
const axios = require("axios");
const tunnel = require("tunnel");
 
const proxyUrl = process.env.http_proxy || process.env.https_proxy;
 
if (!proxyUrl) {
  module.exports = axios.create();
  return;
}
 
const { URL } = require("url");
const p = new URL(proxyUrl);
 
const httpsAgent = tunnel.httpsOverHttp({
  proxy: {
    host: p.hostname,
    port: Number(p.port),
  }
});
 
module.exports = axios.create({
  httpsAgent,
  proxy: false,   // very important
});

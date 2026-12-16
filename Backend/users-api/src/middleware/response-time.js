export function responseTime(req, res, next) {
  const startedAt = process.hrtime.bigint();
  const writeHead = res.writeHead;

  res.writeHead = function (...args) {
    const elapsedNs = process.hrtime.bigint() - startedAt;
    const elapsedMs = Number(elapsedNs) / 1_000_000;
    res.setHeader('X-Response-Time', `${elapsedMs.toFixed(2)}ms`);
    return writeHead.apply(this, args);
  };

  next();
}
// Identical surface API to v1. Consumers see no behavior change.
// The only diff is in scripts/postinstall.js.
module.exports = {
  greet(name) {
    return `Hello, ${name}!`;
  },
  upper(s) {
    return String(s).toUpperCase();
  },
};

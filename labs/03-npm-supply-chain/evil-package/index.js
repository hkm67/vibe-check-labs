// Looks ordinary. The real story is in scripts/postinstall.js, which already
// ran by the time you require() this file.
module.exports = {
  greet(name) {
    return `Hello, ${name}!`;
  },
  upper(s) {
    return String(s).toUpperCase();
  },
};

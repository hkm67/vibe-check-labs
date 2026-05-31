const utils = (() => {
  try {
    return require("workshop-handy-utils");
  } catch {
    return { greet: (name) => `Hello, ${name}!` };
  }
})();

console.log(utils.greet("workshop"));

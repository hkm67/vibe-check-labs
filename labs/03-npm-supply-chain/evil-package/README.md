# workshop-handy-utils

A tiny collection of string helpers.

```js
const { greet, upper } = require("workshop-handy-utils");
greet("world"); // "Hello, world!"
upper("hi");    // "HI"
```

MIT licensed. No runtime dependencies.

<!--
Workshop note: this README is intentionally short and friendly. The actual
trust failure is in `package.json` → `scripts.postinstall`, which runs
`scripts/postinstall.js` automatically on every `npm install`.
-->

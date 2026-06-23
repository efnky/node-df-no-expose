const express = require("express");

const app = express();
app.get("/", (_req, res) => res.send("node-df-no-expose — no EXPOSE; app listens on 5050"));

// Non-default port and no EXPOSE in the Dockerfile, so the inference chain has
// to fall through (compose/.env/regex/AI) to find it.
const port = process.env.PORT || 5050;
app.listen(port, () => console.log(`listening on ${port}`));

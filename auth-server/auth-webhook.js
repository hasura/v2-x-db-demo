const express = require("express");
const app = express();

app.use(express.json());

app.post("/auth", (req, res) => {
  console.log("✅ Sanity check: Auth webhook called");
  // Simple auth that returns user_id from headers
  const userId = req.headers["x-user-id"] || "1";

  res.json({
    "X-Hasura-User-Id": userId,
    "X-Hasura-Role": "user",
  });
});

app.listen(3001, () => {
  console.log("Auth webhook running on port 3001");
});

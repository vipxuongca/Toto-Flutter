// routes/todo-check-done.js
import express from "express";
import Todo from "../models/todo-model.js";

const router = express.Router();

// PATCH /api/todo/check/:title
// Payload optional: { "status": "done" } or { "status": "not done" }
// If no payload, it toggles automatically
router.patch("/:title", async (req, res) => {
  try {
    const { title } = req.params;
    const { status } = req.body;

    let todo = await Todo.findOne({ title });
    if (!todo) {
      return res.status(404).json({ error: "Todo not found" });
    }

    // If a status is provided, set it. Otherwise, toggle.
    if (status === "done" || status === "not done") {
      todo.status = status;
    } else {
      todo.status = todo.status === "done" ? "not done" : "done";
    }

    await todo.save();
    res.json(todo);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

export default router;

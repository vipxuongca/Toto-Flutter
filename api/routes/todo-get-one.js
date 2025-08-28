// routes/todo-get-one.js
import express from "express";
import Todo from "../models/todo-model.js";

const router = express.Router();

// GET /api/todo/get-one/:title
router.get("/:title", async (req, res) => {
  try {
    const { title } = req.params;
    const todo = await Todo.findOne({ title: title });

    if (!todo) {
      return res.status(404).json({ error: "Todo not found" });
    }

    res.json(todo);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

export default router;

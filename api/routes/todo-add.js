// routes/todo-add.js
import express from "express";
import Todo from "../models/todo-model.js";

const router = express.Router();

// POST /api/todo/add
router.post("/", async (req, res) => {
  try {
    const { title, description, status } = req.body;

    const todo = new Todo({
      title,
      description,
      status: status || "not done", // default
    });

    await todo.save();
    res.status(201).json(todo);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

export default router;

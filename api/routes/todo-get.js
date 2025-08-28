// routes/todo-get.js
import express from "express";
import Todo from "../models/todo-model.js";

const router = express.Router();

// GET /api/todo/get
router.get("/", async (req, res) => {
  try {
    const todos = await Todo.find().sort({ createdAt: -1 }); // newest first
    res.json(todos);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

export default router;

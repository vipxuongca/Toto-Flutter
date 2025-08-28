// routes/todo-delete.js
import express from "express";
import Todo from "../models/todo-model.js";

const router = express.Router();

// DELETE /api/todo/delete/:title
router.delete("/:title", async (req, res) => {
  try {
    const { title } = req.params;

    const deleted = await Todo.findOneAndDelete({ title });

    if (!deleted) {
      return res.status(404).json({ error: "Todo not found" });
    }

    res.json({ message: "Todo deleted successfully", todo: deleted });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

export default router;

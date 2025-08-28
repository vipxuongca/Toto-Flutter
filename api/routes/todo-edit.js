// routes/todo-edit.js
import express from "express";
import Todo from "../models/todo-model.js";

const router = express.Router();

// PUT /api/todo/edit/:title
router.put("/:title", async (req, res) => {
  try {
    const { title } = req.params;
    const { description, status } = req.body;

    const updated = await Todo.findOneAndUpdate(
      { title },
      { description, status },
      { new: true, runValidators: true }
    );

    if (!updated) {
      return res.status(404).json({ error: "Todo not found" });
    }
    console.log("Edit Todo successfully");
    res.json(updated);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

export default router;

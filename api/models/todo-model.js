import mongoose from "mongoose";

const todoSchema = new mongoose.Schema(
  {
    title: { type: String, required: true, unique: true },
    description: { type: String }, // optional text
    status: {
      type: String,
      enum: ["done", "not done"],
      default: "not done"
    },
  },
  { timestamps: true } // auto adds createdAt & updatedAt
);

export default mongoose.model("Todo", todoSchema);

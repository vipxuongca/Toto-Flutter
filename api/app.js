// environment
import dotenv from 'dotenv';
const envFile = `.env.${process.env.NODE_ENV || 'development'}`;
dotenv.config({ path: envFile });

//tools
import express from 'express';
import bodyParser from 'body-parser';
import cors from 'cors';

//modules
import conn from './config/db.js'

//routing modules
import todoGet from './routes/todo-get.js';
import todoGetOne from './routes/todo-get-one.js';
import todoCheckDone from './routes/todo-check-done.js';
import todoAdd from './routes/todo-add.js';
import todoEdit from './routes/todo-edit.js';
import todoDelete from './routes/todo-delete.js';

//initialisation
const app = express();
const PORT = process.env.PORT || 4500;
const allowedOrigins = process.env.ALLOWED_ORIGIN
  ? process.env.ALLOWED_ORIGIN.split(',').map(o => o.trim())
  : [];
  
app.use(cors({
  origin: function (origin, callback) {
    if (!origin || allowedOrigins.includes(origin)) {
      callback(null, true);
    } else {
      callback(new Error("Not allowed by CORS"));
    }
  },
  credentials: true,
}));
conn();

// set up dependencies
app.use(bodyParser.json());

// Routes listing
app.use('/api/todo/add', todoAdd);
app.use('/api/todo/edit', todoEdit);
app.use('/api/todo/delete', todoDelete);
app.use('/api/todo/get', todoGet);
app.use('/api/todo/get-one', todoGetOne);
app.use('/api/todo/check', todoCheckDone);

//listen
app.listen(PORT, () => console.log(`Server running on port: http://localhost:${PORT}`));
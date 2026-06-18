const express = require("express");
const cors = require("cors");

const app = express();
app.use(cors());

const words = [
  {
    word: "Apple",
    meaning: "A fruit",
    translation: "Manzana",
  },
  {
    word: "Beautiful",
    meaning: "Pleasing to look at",
    translation: "Hermosa",
  },
  {
    word: "Book",
    meaning: "Collection of pages",
    translation: "Libro",
  },
  {
    word: "Friend",
    meaning: "A person you like",
    translation: "Amigo",
  },
];

app.get("/words", (req, res) => {
  res.json(words);
});

app.listen(3000, () => {
  console.log("✅ Server running at http://localhost:3000");
});
const mongoose = require('mongoose');

mongoose.connect("process.env.mongodb+srv://16-Moreno:<21112024>@sjo-gbd-16.oxshgmq.mongodb.net/Proyecto")
  .then(() => console.log("Mongo conectado"))
  .catch(err => console.log(err))
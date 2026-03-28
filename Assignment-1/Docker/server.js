const express = require('express');
const app = express();

const PORT = 8080;

app.use(express.json());

// Dummy bus data
let buses = [
  { id: 1, route: "Hyderabad to Bangalore", seats: 5 },
  { id: 2, route: "Chennai to Hyderabad", seats: 3 }
];

// Home route
app.get('/', (req, res) => {
  res.send("Bus Booking App Running");
});

// Get all buses
app.get('/buses', (req, res) => {
  res.json(buses);
});

// Book a seat
app.post('/book/:id', (req, res) => {
  const busId = parseInt(req.params.id);
  const bus = buses.find(b => b.id === busId);

  if (!bus) {
    return res.status(404).send("Bus not found");
  }

  if (bus.seats > 0) {
    bus.seats -= 1;
    return res.send(`Seat booked on ${bus.route}`);
  } else {
    return res.send("No seats available");
  }
});

// Health check
app.get('/health', (req, res) => {
  res.status(200).send("OK");
});

// Start server
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
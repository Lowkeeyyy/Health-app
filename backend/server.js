const express = require('express');
const bodyParser = require('body-parser');
const cors = require('cors');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;
const DATA_FILE = path.join(__dirname, 'data.json');

app.use(cors());
app.use(bodyParser.json());

// Helper to read data
const readData = () => {
    if (!fs.existsSync(DATA_FILE)) {
        const initialData = {
            meals: [],
            workouts: [],
            profile: {
                name: "User",
                weightKg: 70,
                heightCm: 170,
                age: 25,
                isMale: true,
                isEmailVerified: false,
                lastCloudSync: null
            }
        };
        fs.writeFileSync(DATA_FILE, JSON.stringify(initialData, null, 2));
        return initialData;
    }
    const raw = fs.readFileSync(DATA_FILE);
    return JSON.parse(raw);
};

// Helper to write data
const writeData = (data) => {
    fs.writeFileSync(DATA_FILE, JSON.stringify(data, null, 2));
};

// Routes
app.get('/api/data', (req, res) => {
    res.json(readData());
});

app.post('/api/meals', (req, res) => {
    const data = readData();
    const newMeal = { ...req.body, id: Date.now().toString() };
    data.meals.push(newMeal);
    writeData(data);
    res.status(201).json(newMeal);
});

app.post('/api/workouts', (req, res) => {
    const data = readData();
    const newWorkout = { ...req.body, id: Date.now().toString() };
    data.workouts.push(newWorkout);
    writeData(data);
    res.status(201).json(newWorkout);
});

app.post('/api/profile', (req, res) => {
    const data = readData();
    data.profile = { ...data.profile, ...req.body };
    writeData(data);
    res.json(data.profile);
});

app.delete('/api/meals/:id', (req, res) => {
    const data = readData();
    data.meals = data.meals.filter(m => m.id !== req.params.id);
    writeData(data);
    res.status(204).send();
});

app.delete('/api/workouts/:id', (req, res) => {
    const data = readData();
    data.workouts = data.workouts.filter(w => w.id !== req.params.id);
    writeData(data);
    res.status(204).send();
});

app.listen(PORT, () => {
    console.log(`Backend server running on http://localhost:${PORT}`);
});

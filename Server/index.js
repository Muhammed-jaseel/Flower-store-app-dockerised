let env = process.env.NODE_ENV || 'development'

let settings = require('./config/settings')[env]

const express = require('express')
const app = express()
const path = require('path')

require('./config/database')(settings)
require('./config/express')(app)
require('./config/routes')(app)
require('./config/passport')()

// Serve static files from the "public" directory
app.use(express.static(path.join(__dirname, 'public')))

// Handle client-side routing, return all requests to the React app
app.get('*', (req, res) => {
    res.sendFile(path.join(__dirname, 'public', 'index.html'))
})

app.listen(settings.port)
console.log(`Server listening on port ${settings.port}...`)
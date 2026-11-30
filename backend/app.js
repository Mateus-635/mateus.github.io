import express from "express"
import cors from "cors"
import sequelize from "./src/config/database.js"
import materiaRoutes from "./src/routes/materiaRoutes.js"
import professorRoutes from "./src/routes/professorRoutes.js"
import authRoutes from "./src/routes/authRoutes.js"

import Professor from "./src/models/Professor.js"
import Materia from "./src/models/Materia.js"

Professor.hasMany(Materia, { foreignKey: "professorId", as: "materias" })
Materia.belongsTo(Professor, { foreignKey: "professorId", as: "professor" })

const app = express()
const PORT = process.env.PORT || 3000

app.use(express.urlencoded({ extended: true }))
app.use(cors())
app.use(express.json())

app.use("/api/auth", authRoutes)
app.use("/api", materiaRoutes)
app.use("/api", professorRoutes)

async function iniciarServer() {
    try {
        await sequelize.authenticate()
        console.log("Banco de Dados MySQL sincronizado com sucesso via Sequelize!")

        app.listen(PORT, () => {
            console.log(`Servidor rodando na port http://localhost:${PORT}`)
        })
    } catch (error) {
        console.log("Não foi possível conectar ao banco de dados:", error)
        process.exit(1)
    }
}

iniciarServer()

export default app
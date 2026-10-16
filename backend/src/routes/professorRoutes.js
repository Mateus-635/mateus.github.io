import { Router } from "express"
import {
    criarProfessor,
    listarProfessores,
    buscarProfessorPorId,
    atualizarProfessor,
    deletarProfessor
} from "../controllers/professorControllers.js"
import authMiddleware from "../middlewares/authMiddleware.js"

const router = Router()

router.get("/professores", listarProfessores)
router.get("/professores/:id", buscarProfessorPorId)

router.post("/professores", authMiddleware, criarProfessor)
router.put("/professores/:id", authMiddleware, atualizarProfessor)
router.delete("/professores/:id", authMiddleware, deletarProfessor)

export default router
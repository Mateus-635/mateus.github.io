import { Router } from "express"
import {
    criarMateria,
    listarMaterias,
    buscarMateria,
    atualizarMateria,
    deletarMateria
} from "../controllers/materiaControler.js"
import authMiddleware from "../middlewares/authMiddleware.js"
import { upload } from "../config/multer.js"

const router = Router()

router.get("/materias", listarMaterias)
router.get("/materias/:slug", buscarMateria)

router.post("/materias", authMiddleware, upload.array("fotos"), criarMateria)
router.put("/materias/:id", authMiddleware, upload.array("fotos"), atualizarMateria)
router.delete("/materias/:id", authMiddleware, deletarMateria)

export default router
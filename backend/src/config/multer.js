import multer from "multer"
import path from "node:path"
import { fileURLToPath } from "node:url"

const _filename = fileURLToPath(import.meta.url)
const _dirname = path.dirname(_filename)

export const publicPasta = path.resolve(_dirname, "../../../frontend/public/uploads")

const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, publicPasta)
    },
    filename: (req, file, cb) => {
        const sufixoUnico = Date.now() + "-" + Math.floor(Math.random() * 1e9)
        const extensao = path.extname(file.originalname)
        cb(null, `${file.fieldname}-${sufixoUnico}${extensao}`)
    }
})

export const upload = multer({ storage })
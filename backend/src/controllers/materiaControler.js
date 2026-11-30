import Materia from "../models/Materia.js"
import Professor from "../models/Professor.js"

const CAMPOS_PERMITIDOS = [
    "nome", "slug", "spriteIcon", "projetos", "codigos", "fotos", "relatorios",
    "aprendizagens", "competencias", "autoavaliacao", "professorId",
    "fundamentosTeoricos", "participacaoSalaAula", "reflexaoCritica",
    "conexoesInterdisciplinares", "aprendizadosVida"
]

function filtrarCampos(body) {
    const dados = {}
    for (const campo of CAMPOS_PERMITIDOS) {
        if (body[campo] !== undefined) dados[campo] = body[campo]
    }

    if (dados.professorId === "") dados.professorId = null

    return dados
}

export const criarMateria = async (req, res) => {
    try {
        const dadosMateria = filtrarCampos(req.body)

        if (req.files && req.files.length > 0) {
            dadosMateria.fotos = JSON.stringify(req.files.map(file => file.filename))
        }

        const novaMateria = await Materia.create(dadosMateria)
        return res.status(201).json(novaMateria)
    } catch (error) {
        return res.status(400).json({ error: "Erro ao criar matéria. Verifique os dados", details: error.message })
    }
}

export const listarMaterias = async (req, res) => {
    try {
        const materias = await Materia.findAll({
            include: { model: Professor, as: "professor" }
        })
        return res.status(200).json(materias)
    } catch (error) {
        console.error(error)
        return res.status(500).json({ error: "Erro interno ao listar matérias" })
    }
}

export const buscarMateria = async (req, res) => {
    try {
        const { slug } = req.params
        const materia = await Materia.findOne({
            where: { slug },
            include: { model: Professor, as: "professor" }
        })

        if (!materia) {
            return res.status(404).json({ error: "Matéria não encontrada" })
        }
        return res.status(200).json(materia)
    } catch (error) {
        console.error(error)
        return res.status(500).json({ error: "Erro ao buscar os detalhes da matéria" })
    }
}

export const atualizarMateria = async (req, res) => {
    try {
        const { id } = req.params
        const dadosMateria = filtrarCampos(req.body)

        if (req.files && req.files.length > 0) {
            dadosMateria.fotos = JSON.stringify(req.files.map(file => file.filename))
        }

        const [updated] = await Materia.update(dadosMateria, { where: { id } })

        if (!updated) {
            return res.status(404).json({ error: "Matéria não encontrada para atualização" })
        }
        const materiaAtualizada = await Materia.findByPk(id)
        return res.status(200).json(materiaAtualizada)
    } catch (error) {
        return res.status(400).json({ error: "Erro ao atualizar dados", details: error.message })
    }
}

export const deletarMateria = async (req, res) => {
    try {
        const { id } = req.params
        const deleted = await Materia.destroy({ where: { id } })

        if (!deleted) {
            return res.status(404).json({ error: "Matéria não encontrada" })
        }
        return res.status(204).send()
    } catch (error) {
        console.error(error)
        return res.status(500).json({ error: "Erro ao deletar matéria" })
    }
}
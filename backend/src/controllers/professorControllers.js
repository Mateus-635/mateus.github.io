import Professor from "../models/Professor.js"
import Materia from "../models/Materia.js"

export const criarProfessor = async (req, res) => {
    try {
        const { nome, avatarUrl } = req.body
        const novoProfessor = await Professor.create({ nome, avatarUrl })
        return res.status(201).json(novoProfessor)
    } catch (error) {
        return res.status(400).json({ error: "Erro ao criar professor. Verifique os dados", details: error.message })
    }
}

export const listarProfessores = async (req, res) => {
    try {
        const professores = await Professor.findAll({
            include: { model: Materia, as: "materias" }
        })
        return res.status(200).json(professores)
    } catch (error) {
        console.error(error)
        return res.status(500).json({ error: "Erro ao listar professores" })
    }
}

export const buscarProfessorPorId = async (req, res) => {
    try {
        const { id } = req.params
        const professor = await Professor.findByPk(id, {
            include: { model: Materia, as: "materias" }
        })

        if (!professor) {
            return res.status(404).json({ error: "Professor não encontrado" })
        }
        return res.status(200).json(professor)
    } catch (error) {
        console.error(error)
        return res.status(500).json({ error: "Erro ao buscar professor" })
    }
}

export const atualizarProfessor = async (req, res) => {
    try {
        const { id } = req.params
        const { nome, avatarUrl } = req.body
        const [updated] = await Professor.update({ nome, avatarUrl }, { where: { id } })

        if (!updated) {
            return res.status(404).json({ error: "Professor não encontrado para atualização" })
        }
        const professorAtualizado = await Professor.findByPk(id)
        return res.status(200).json(professorAtualizado)
    } catch (error) {
        return res.status(400).json({ error: "Erro ao atualizar professor", details: error.message })
    }
}

export const deletarProfessor = async (req, res) => {
    try {
        const { id } = req.params
        const deleted = await Professor.destroy({ where: { id } })

        if (!deleted) {
            return res.status(404).json({ error: "Professor não encontrado" })
        }
        return res.status(204).send()
    } catch (error) {
        console.error(error)
        return res.status(500).json({ error: "Erro ao deletar professor" })
    }
}

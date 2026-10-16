import { useEffect, useState } from "react"
import { useAuth } from "../hooks/useAuth.js"
import "./Admin.css"

const API_URL = "http://localhost:3000/api"

const FORM_VAZIO = {
    nome: "",
    slug: "",
    professorId: "",
    descricaoIntroducao: "",
    projetos: "",
    codigos: "",
    relatorios: "",
    aprendizagens: "",
    competencias: "",
    autoavaliacao: "",
}

function parseFotos(valor) {
    if (!valor) return []
    try {
        const lista = JSON.parse(valor)
        return Array.isArray(lista) ? lista : []
    } catch {
        return []
    }
}

const AdminMaterias = () => {
    const { token } = useAuth()
    const [materias, setMaterias] = useState([])
    const [professores, setProfessores] = useState([])
    const [form, setForm] = useState(FORM_VAZIO)
    const [fotosAtuais, setFotosAtuais] = useState([])
    const [novasFotos, setNovasFotos] = useState([])
    const [idEdicao, setIdEdicao] = useState(null)
    const [erro, setErro] = useState(null)

    const carregarDados = async () => {
        try {
            const [resMaterias, resProfessores] = await Promise.all([
                fetch(`${API_URL}/materias`),
                fetch(`${API_URL}/professores`),
            ])

            if (!resMaterias.ok || !resProfessores.ok) {
                throw new Error("A API respondeu com erro")
            }

            const listaMaterias = await resMaterias.json()
            const listaProfessores = await resProfessores.json()
            setMaterias(Array.isArray(listaMaterias) ? listaMaterias : [])
            setProfessores(Array.isArray(listaProfessores) ? listaProfessores : [])
        } catch {
            setErro("Não foi possível carregar matérias e professores. Confira o terminal do backend para ver o motivo.")
        }
    }

    useEffect(() => {
        carregarDados()
    }, [])

    const handleChange = (e) => {
        const { name, value } = e.target
        setForm((atual) => ({ ...atual, [name]: value }))
    }

    const handleFotosChange = (e) => {
        setNovasFotos(Array.from(e.target.files))
    }

    const iniciarEdicao = (materia) => {
        setIdEdicao(materia.id)
        setForm({
            nome: materia.nome ?? "",
            slug: materia.slug ?? "",
            professorId: materia.professorId ?? "",
            descricaoIntroducao: materia.descricaoIntroducao ?? "",
            projetos: materia.projetos ?? "",
            codigos: materia.codigos ?? "",
            relatorios: materia.relatorios ?? "",
            aprendizagens: materia.aprendizagens ?? "",
            competencias: materia.competencias ?? "",
            autoavaliacao: materia.autoavaliacao ?? "",
        })
        setFotosAtuais(parseFotos(materia.fotos))
        setNovasFotos([])
    }

    const cancelarEdicao = () => {
        setIdEdicao(null)
        setForm(FORM_VAZIO)
        setFotosAtuais([])
        setNovasFotos([])
    }

    const handleSalvar = async (e) => {
        e.preventDefault()
        setErro(null)

        const url = idEdicao ? `${API_URL}/materias/${idEdicao}` : `${API_URL}/materias`
        const method = idEdicao ? "PUT" : "POST"

        const corpo = new FormData()
        Object.entries(form).forEach(([chave, valor]) => {
            corpo.append(chave, valor)
        })
        novasFotos.forEach((arquivo) => {
            corpo.append("fotos", arquivo)
        })

        const resposta = await fetch(url, {
            method,
            headers: { Authorization: `Bearer ${token}` },
            body: corpo,
        })

        if (!resposta.ok) {
            const dados = await resposta.json()
            setErro(dados.details || dados.error || "Erro ao salvar matéria")
            return
        }

        cancelarEdicao()
        await carregarDados()
    }

    const handleExcluir = async (id) => {
        const resposta = await fetch(`${API_URL}/materias/${id}`, {
            method: "DELETE",
            headers: { Authorization: `Bearer ${token}` },
        })

        if (!resposta.ok) {
            const dados = await resposta.json()
            setErro(dados.error || "Erro ao excluir matéria")
            return
        }

        await carregarDados()
    }

    return (
        <main className="admin-page">
            <h1>Gerenciar Matérias</h1>

            <form className="admin-form" onSubmit={handleSalvar}>
                <h2>{idEdicao ? "Editar matéria" : "Nova matéria"}</h2>

                <label htmlFor="nome">Nome</label>
                <input id="nome" name="nome" value={form.nome} onChange={handleChange} required />

                <label htmlFor="slug">Slug (ex.: banco-de-dados)</label>
                <input id="slug" name="slug" value={form.slug} onChange={handleChange} required />

                <label htmlFor="professorId">Professor</label>
                <select id="professorId" name="professorId" value={form.professorId} onChange={handleChange}>
                    <option value="">-- Selecione um Professor (Opcional) --</option>
                    {professores.map((professor) => (
                        <option key={professor.id} value={professor.id}>{professor.nome}</option>
                    ))}
                </select>

                <label htmlFor="descricaoIntroducao">Descrição de introdução</label>
                <textarea id="descricaoIntroducao" name="descricaoIntroducao" value={form.descricaoIntroducao} onChange={handleChange} rows={2} />

                <label htmlFor="projetos">Projetos desenvolvidos</label>
                <textarea id="projetos" name="projetos" value={form.projetos} onChange={handleChange} rows={3} />

                <label htmlFor="codigos">Códigos produzidos</label>
                <textarea id="codigos" name="codigos" value={form.codigos} onChange={handleChange} rows={3} />

                <label htmlFor="fotos">Registros fotográficos (imagens)</label>
                {fotosAtuais.length > 0 && (
                    <div className="admin-fotos-atuais">
                        {fotosAtuais.map((arquivo) => (
                            <img key={arquivo} src={`/uploads/${arquivo}`} alt="" />
                        ))}
                    </div>
                )}
                <input type="file" id="fotos" name="fotos" accept="image/*" multiple onChange={handleFotosChange} />
                {idEdicao && (
                    <p className="admin-dica">
                        Selecionar novos arquivos substitui as fotos atuais. Deixe em branco para mantê-las.
                    </p>
                )}

                <label htmlFor="relatorios">Relatórios técnicos</label>
                <textarea id="relatorios" name="relatorios" value={form.relatorios} onChange={handleChange} rows={3} />

                <label htmlFor="aprendizagens">Aprendizagens construídas</label>
                <textarea id="aprendizagens" name="aprendizagens" value={form.aprendizagens} onChange={handleChange} rows={3} />

                <label htmlFor="competencias">Competências desenvolvidas</label>
                <textarea id="competencias" name="competencias" value={form.competencias} onChange={handleChange} rows={3} />

                <label htmlFor="autoavaliacao">Autoavaliação</label>
                <textarea id="autoavaliacao" name="autoavaliacao" value={form.autoavaliacao} onChange={handleChange} rows={3} />

                {erro && <p className="admin-erro">{erro}</p>}

                <div className="admin-form-botoes">
                    <button type="submit">{idEdicao ? "Salvar alterações" : "Criar matéria"}</button>
                    {idEdicao && <button type="button" onClick={cancelarEdicao}>Cancelar</button>}
                </div>
            </form>

            <table className="admin-table">
                <thead>
                    <tr>
                        <th>Nome</th>
                        <th>Slug</th>
                        <th>Professor</th>
                        <th>Fotos</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                    {materias.map((materia) => (
                        <tr key={materia.id}>
                            <td>{materia.nome}</td>
                            <td>{materia.slug}</td>
                            <td>{materia.professor?.nome ?? "—"}</td>
                            <td>{parseFotos(materia.fotos).length}</td>
                            <td>
                                <button type="button" onClick={() => iniciarEdicao(materia)}>Editar</button>
                                <button type="button" onClick={() => handleExcluir(materia.id)}>Excluir</button>
                            </td>
                        </tr>
                    ))}
                </tbody>
            </table>
        </main>
    )
}

export default AdminMaterias
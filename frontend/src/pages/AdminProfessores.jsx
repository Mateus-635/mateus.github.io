import { useEffect, useState } from "react"
import { useAuth } from "../hooks/useAuth.js"
import "./Admin.css"

const API_URL = "http://localhost:3000/api"

const AdminProfessores = () => {
    const { token } = useAuth()
    const [professores, setProfessores] = useState([])
    const [nome, setNome] = useState("")
    const [idEdicao, setIdEdicao] = useState(null)
    const [erro, setErro] = useState(null)
    const [imagemAtual, setImagemAtual] = useState("/Mega_Andando.gif")

    const carregarProfessores = async () => {
        try {
            const resposta = await fetch(`${API_URL}/professores`)

            if (!resposta.ok) {
                throw new Error("A API respondeu com erro")
            }

            const lista = await resposta.json()
            setProfessores(Array.isArray(lista) ? lista : [])
        } catch {
            setErro("Não foi possível carregar os professores. Confira o terminal do backend para ver o motivo.")
        }
    }

    useEffect(() => {
        carregarProfessores()
    }, [])

    const iniciarEdicao = (professor) => {
        setIdEdicao(professor.id)
        setNome(professor.nome ?? "")
        setImagemAtual("/Mega_Parado.png")
    }

    const cancelarEdicao = () => {
        setIdEdicao(null)
        setNome("")
        setImagemAtual("/Mega_Andando.gif")
    }

    const handleSalvar = async (e) => {
        e.preventDefault()
        setErro(null)
        setImagemAtual("/Mega_Andando.gif")

        const url = idEdicao ? `${API_URL}/professores/${idEdicao}` : `${API_URL}/professores`
        const method = idEdicao ? "PUT" : "POST"

        const resposta = await fetch(url, {
            method,
            headers: {
                "Content-Type": "application/json",
                Authorization: `Bearer ${token}`,
            },
            body: JSON.stringify({ nome }),
        })

        if (!resposta.ok) {
            const dados = await resposta.json()
            setErro(dados.details || dados.error || "Erro ao salvar professor")
            return
        }

        cancelarEdicao()
        await carregarProfessores()
        setImagemAtual("/Mega_Andando.gif")
    }

    const handleExcluir = async (id) => {
        const resposta = await fetch(`${API_URL}/professores/${id}`, {
            method: "DELETE",
            headers: { Authorization: `Bearer ${token}` },
        })

        if (!resposta.ok) {
            const dados = await resposta.json()
            setErro(dados.error || "Erro ao excluir professor")
            return
        }

        await carregarProfessores()
    }

    return (
        <main className="admin-page">
            <h1>Gerenciar Professores</h1>

            <form className="admin-form" onSubmit={handleSalvar}>
                <img src="/Dr_Light_Mugshot.png" alt="" className="form-corner-image" />
                <h2>{idEdicao ? "Editar professor" : "Novo professor"}</h2>

                <label htmlFor="nome">Nome</label>
                <input id="nome" value={nome} onChange={(e) => setNome(e.target.value)} required />

                {erro && <p className="admin-erro">{erro}</p>}

                <div className="admin-form-botoes">
                    <button type="submit">{idEdicao ? "Salvar alterações" : "Criar professor"}</button>
                    {idEdicao && <button type="button" onClick={cancelarEdicao}>Cancelar</button>}
                </div>
            </form>

            <div className="container-imagem-fixa">
                <img src={imagemAtual}/>
            </div>

            <table className="admin-table">
                <thead>
                    <tr>
                        <th>Nome</th>
                        <th>Matérias</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                    {professores.map((professor) => (
                        <tr key={professor.id}>
                            <td>{professor.nome}</td>
                            <td>{professor.materias?.length ?? 0}</td>
                            <td>
                                <button type="button" onClick={() => iniciarEdicao(professor)}>Editar</button>
                                <button type="button" onClick={() => handleExcluir(professor.id)}>Excluir</button>
                            </td>
                        </tr>
                    ))}
                </tbody>
            </table>
        </main>
    )
}

export default AdminProfessores
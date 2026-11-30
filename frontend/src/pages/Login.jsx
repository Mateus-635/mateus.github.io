import { useState } from "react"
import { useNavigate } from "react-router-dom"
import { useAuth } from "../hooks/useAuth.js"
import "./Login.css"

const Login = () => {
    const [usuario, setUsuario] = useState("")
    const [senha, setSenha] = useState("")
    const [erro, setErro] = useState(null)
    const [carregando, setCarregando] = useState(false)
    const { login } = useAuth()
    const navigate = useNavigate()

    const handleSubmit = async (e) => {
        e.preventDefault()
        setErro(null)
        setCarregando(true)
        try {
            await login(usuario, senha)
            navigate("/admin/materias")
        } catch (error) {
            setErro(error.message)
        } finally {
            setCarregando(false)
        }
    }

    return (
        <main className="login-page">
            <title>Portfolio Man - Login</title>
            <form className="login-form" onSubmit={handleSubmit}>
                <h1>LOGIN ADMIN</h1>

                <label htmlFor="usuario">Usuário</label>
                <input
                    id="usuario"
                    type="text"
                    value={usuario}
                    onChange={(e) => setUsuario(e.target.value)}
                    autoComplete="username"
                    required
                />

                <label htmlFor="senha">Senha</label>
                <input
                    id="senha"
                    type="password"
                    value={senha}
                    onChange={(e) => setSenha(e.target.value)}
                    autoComplete="current-password"
                    required
                />

                {erro && <p className="login-erro">{erro}</p>}

                <button type="submit" disabled={carregando}>
                    {carregando ? "Entrando..." : "Entrar"}
                </button>
            </form>
        </main>
    )
}

export default Login
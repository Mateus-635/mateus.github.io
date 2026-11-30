import { useState } from "react"
import { AuthContext } from "./auth-context.js"

const API_URL = "http://localhost:3000/api"

export const AuthProvider = ({ children }) => {
    const [token, setToken] = useState(() => localStorage.getItem("adminToken"))

    const login = async (usuario, senha) => {
        const resposta = await fetch(`${API_URL}/auth/login`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ usuario, senha })
        })

        if (!resposta.ok) {
            const erro = await resposta.json()
            throw new Error(erro.error || "Falha no login")
        }

        const dados = await resposta.json()
        localStorage.setItem("adminToken", dados.token)
        setToken(dados.token)
    }

    const logout = () => {
        localStorage.removeItem("adminToken")
        setToken(null)
    }

    return (
        <AuthContext.Provider value={{ token, isAuthenticated: !!token, login, logout }}>
            {children}
        </AuthContext.Provider>
    )
}
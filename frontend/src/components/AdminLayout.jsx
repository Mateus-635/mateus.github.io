import { Outlet, Link } from "react-router-dom"
import { useAuth } from "../hooks/useAuth.js"
import "./AdminLayout.css"

const AdminLayout = () => {
    const { logout } = useAuth()

    return (
        <div className="app-shell admin-area">
            <nav className="admin-navbar">
                <div className="nav-logo">Painel Admin</div>
                <div className="nav-links">
                    <Link to="/admin/professores" className="nav-item">Gerenciar Professores</Link>
                    <Link to="/admin/materias" className="nav-item">Gerenciar Matérias</Link>
                    <button type="button" to="/" onClick={logout} className="nav-item nav-logout">Sair</button>
                </div>
            </nav>
            <Outlet />
        </div>
    )
}

export default AdminLayout

import { Link, Outlet } from "react-router-dom"
import StageSelect from "./StageSelect.jsx"

const PublicLayout = () => (
    <div className="app-shell">
        <header className="public-header">
        <nav>
          <Link to="/login" className="login-shortcut-btn">
            Área do Administrador
          </Link>
        </nav>
      </header>

      <main>
        <StageSelect/>
        <Outlet />
      </main>
    </div>
)

export default PublicLayout

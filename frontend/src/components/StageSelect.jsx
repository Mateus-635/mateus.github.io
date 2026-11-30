import { Link } from "react-router-dom"
import "./StageSelect.css"

const StageSelect = () => {
  return (
    <nav className="stage-select-container">
      <title>Portfolio Man - Stage Select</title>
      <h2 className="stage-select-title">SELECT STAGE</h2>

      <div className="stage-grid">
        <div className="stage-item">
          <Link to="/logica-backend" className="stage-card icon-logica"></Link>
          <span className="stage-name">LÓGICA DE BACK-END</span>
        </div>

        <div className="stage-item">
          <Link to="/banco-de-dados" className="stage-card icon-banco-dados"></Link>
          <span className="stage-name">BANCO DE DADOS</span>
        </div>

        <div className="stage-item">
          <Link to="/desenvolvimento-api" className="stage-card icon-dev-api"></Link>
          <span className="stage-name">DEV DE API</span>
        </div>

        <div className="stage-item">
          <Link to="/revisao-backend" className="stage-card icon-revisao"></Link>
          <span className="stage-name">REVISÃO DE BACK-END</span>
        </div>

        <div className="stage-item">
          <Link to="/wily-castle" className="stage-player-center"></Link>
        </div>

        <div className="stage-item">
          <Link to="/interacao-api" className="stage-card icon-interacao-api"></Link>
          <span className="stage-name">INTERAÇÃO COM API</span>
        </div>

        <div className="stage-item">
          <Link to="/projeto-frontend" className="stage-card icon-projeto-frontend"></Link>
          <span className="stage-name">PROJETO DE FRONT-END</span>
        </div>

        <div className="stage-item">
          <Link to="/projeto-backend" className="stage-card icon-projeto-backend"></Link>
          <span className="stage-name">PROJETO DE BACK-END</span>
        </div>

        <div className="stage-item">
          <Link to="/teste-frontend" className="stage-card icon-teste-frontend"></Link>
          <span className="stage-name">TESTE FRONT-END</span>
        </div>
      </div>
      <p className="home-hint">SELECIONE UMA FASE ACIMA</p>
    </nav>
  )
}
export default StageSelect
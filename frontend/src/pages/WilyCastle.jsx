import { Link } from "react-router-dom"
import "./WilyCastle.css"

const FASES = [
  { to: "/linguagens", nome: "LINGUAGENS", tipo: "bolinha" },
  { to: "/ciencias-humanas", nome: "CIÊNCIAS HUMANAS", tipo: "bolinha" },
  { to: "/ciencias-natureza", nome: "CIÊNCIAS DA NATUREZA", tipo: "bolinha" },
  { to: "/matematica", nome: "MATEMÁTICA", tipo: "caveira" },
]

const PONTOS = [
  { x: 12, y: 80 },
  { x: 32, y: 60 },
  { x: 54, y: 40 },
  { x: 80, y: 22 },
]

const pontosParaTrilha = PONTOS.map(({ x, y }, i) => {
  if (i === 0) return `${x},${y}`
  const anterior = PONTOS[i - 1]
  return `${anterior.x},${y} ${x},${y}`
}).join(" ")

const WilyCastle = () => {
  return (
    <main className="wily-castle">
      <title>Portfolio Man - Wily Castle</title>
      <Link to="/" className="wily-castle_back">
        ‹ VOLTAR AO STAGE SELECT
      </Link>

      <h1 className="wily-castle_title">DR. WILY'S CASTLE</h1>

      <div className="wily-castle_cenario">
        <svg
          className="wily-castle_trilha"
          viewBox="0 0 100 100"
          preserveAspectRatio="none"
          aria-hidden="true"
        >
          <polyline points={pontosParaTrilha} />
        </svg>

        {FASES.map((fase, i) => (
          <Link
            key={fase.to}
            to={fase.to}
            className={`wily-node wily-node--${fase.tipo}`}
            style={{ left: `${PONTOS[i].x}%`, top: `${PONTOS[i].y}%` }}
          >
            {fase.tipo === "caveira" ? (
              <img src="/Skull.png" className="wily-node_caveira" aria-hidden="true"></img>
            ) : (
              <span className="wily-node_bolinha" aria-hidden="true" />
            )}
            <span className="wily-node_nome">{fase.nome}</span>
          </Link>
        ))}
      </div>
    </main>
  )
}

export default WilyCastle
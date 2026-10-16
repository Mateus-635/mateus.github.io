import { useEffect, useState } from "react"
import { Link } from "react-router-dom"
import "./MateriaPage.css"

const API_URL = "http://localhost:3000/api"

const SECOES = [
  { chave: "projetos", titulo: "Projetos desenvolvidos" },
  { chave: "codigos", titulo: "Códigos produzidos" },
  { chave: "fotos", titulo: "Registros fotográficos" },
  { chave: "relatorios", titulo: "Relatórios técnicos" },
  { chave: "aprendizagens", titulo: "Aprendizagens construídas" },
  { chave: "competencias", titulo: "Competências desenvolvidas" },
  { chave: "autoavaliacao", titulo: "Autoavaliação" },
]

function parseFotos(valor) {
  if (!valor) return []
  try {
    const lista = JSON.parse(valor)
    return Array.isArray(lista) ? lista : []
  } catch {
    return []
  }
}

const MateriaPage = ({ titulo, slug }) => {
  const [materia, setMateria] = useState(null)
  const [carregando, setCarregando] = useState(true)
  const [erro, setErro] = useState(null)

  useEffect(() => {
    let cancelado = false

    const buscarMateria = async () => {
      setCarregando(true)
      setErro(null)
      setMateria(null)
      try {
        const resposta = await fetch(`${API_URL}/materias/${slug}`)
        if (cancelado) return

        if (!resposta.ok) {
          setErro(resposta.status === 404 ? "not-found" : "falha")
          setCarregando(false)
          return
        }

        const dados = await resposta.json()
        if (!cancelado) {
          setMateria(dados)
          setCarregando(false)
        }
      } catch {
        if (!cancelado) {
          setErro("falha")
          setCarregando(false)
        }
      }
    }

    buscarMateria()

    return () => {
      cancelado = true
    }
  }, [slug])

  const tituloExibido = materia?.nome || titulo

  return (
    <main className="materia-page">
      <Link to="/" className="materia-page_back">
        ‹ VOLTAR AO STAGE SELECT
      </Link>

      <h1 className="materia-page_title">{tituloExibido}</h1>

      {materia?.professor?.nome && (
        <p className="materia-page_meta">Professor: {materia.professor.nome}</p>
      )}

      {materia?.descricaoIntroducao && (
        <p className="materia-page_intro">{materia.descricaoIntroducao}</p>
      )}

      {carregando && <p className="materia-page_status">Carregando...</p>}

      {erro === "not-found" && (
        <p className="materia-page_status">
          Essa matéria ainda não foi cadastrada no painel admin.
        </p>
      )}

      {erro === "falha" && (
        <p className="materia-page_status">
          Não foi possível carregar os dados. Confira se o backend está rodando.
        </p>
      )}

      {!carregando && !erro &&
        SECOES.map(({ chave, titulo: tituloSecao }) => {
          if (chave === "fotos") {
            const fotos = parseFotos(materia.fotos)
            return (
              <section key={chave} className="materia-section">
                <h2>{tituloSecao}</h2>
                {fotos.length > 0 ? (
                  <div className="materia-section_fotos">
                    {fotos.map((arquivo) => (
                      <img key={arquivo} src={`/uploads/${arquivo}`} alt={tituloSecao} />
                    ))}
                  </div>
                ) : (
                  <div className="placeholder">{tituloSecao.toLowerCase()}</div>
                )}
              </section>
            )
          }

          return (
            <section key={chave} className="materia-section">
              <h2>{tituloSecao}</h2>
              {materia[chave] ? (
                <p className="materia-section_texto">{materia[chave]}</p>
              ) : (
                <div className="placeholder">
                  {tituloSecao.toLowerCase()}
                </div>
              )}
            </section>
          )
        })}
    </main>
  )
}

export default MateriaPage
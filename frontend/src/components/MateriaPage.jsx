import { useEffect, useState } from "react"
import { Link } from "react-router-dom"
import { secoesDaMateria } from "../config/secoesMaterias.js"
import Lightbox from "./Lightbox.jsx"
import "./MateriaPage.css"

const API_URL = "http://localhost:3000/api"

const IMAGENS_MATERIAS = {
  "logica-backend": "Bubble_Sprite.gif",
  "banco-de-dados": "Air_Sprite.gif",
  "desenvolvimento-api": "Quick_Sprite.gif",
  "interacao-api": "Wood_Sprite.gif",
  "projeto-backend": "Flash_Sprite.gif",
  "projeto-frontend": "Metal_Sprite.gif",
  "revisao-backend": "Heat_Sprite.gif",
  "teste-frontend": "Crash_Sprite.gif",
  "linguagens": "Mecha_Dragon.gif",
  "ciencias-humanas": "Guts_Tank.gif",
  "ciencias-natureza": "Proto_Sprite.gif",
  "matematica": "Wily_Sprite.gif"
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

const MateriaPage = ({ titulo, slug }) => {
  const [materia, setMateria] = useState(null)
  const [carregando, setCarregando] = useState(true)
  const [erro, setErro] = useState(null)
  const [imagemAtual, setImagemAtual] = useState("")
  const [fotoAberta, setFotoAberta] = useState(null)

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

        const imagem = IMAGENS_MATERIAS[slug] || IMAGENS_MATERIAS[""]
        setImagemAtual(imagem)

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

  const secoes = secoesDaMateria(slug)

  const urlsFotos = parseFotos(materia?.fotos).map((arquivo) => `/uploads/${arquivo}`)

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

      <div className="imagem-fixa-esquerda">
        <img src="MM_Sprite.gif"/>
      </div>

      <div className="imagem-fixa-direita">
        <img src={imagemAtual} data-slug={slug}/>
      </div>

      {!carregando && !erro &&
        secoes.map(({ chave, titulo: tituloSecao }) => {
          if (chave === "fotos") {
            const fotos = parseFotos(materia.fotos)
            return (
              <section key={chave} className="materia-section">
                <h2>{tituloSecao}</h2>
                {fotos.length > 0 ? (
                  <div className="materia-section_fotos">
                    {fotos.map((arquivo, i) => (
                      <button
                        key={arquivo}
                        type="button"
                        className="materia-section_foto"
                        aria-label={`Abrir foto ${i + 1} de ${fotos.length} em tela cheia`}
                        onClick={() => setFotoAberta(i)}
                      >
                        <img src={`/uploads/${arquivo}`} alt={tituloSecao} />
                      </button>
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

      {fotoAberta !== null && urlsFotos[fotoAberta] && (
        <Lightbox
          fotos={urlsFotos}
          indice={fotoAberta}
          onFechar={() => setFotoAberta(null)}
          onMudar={setFotoAberta}
        />
      )}
    </main>
  )
}

export default MateriaPage
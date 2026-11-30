import { useEffect, useRef } from "react"
import "./Lightbox.css"

const Lightbox = ({ fotos, indice, onFechar, onMudar }) => {
  const total = fotos.length
  const dialogoRef = useRef(null)
  const botaoFecharRef = useRef(null)
  const toqueInicialX = useRef(null)

  const irPara = (i) => onMudar((i + total) % total)

  useEffect(() => {
    const focoAnterior = document.activeElement
    const overflowAnterior = document.body.style.overflow
    document.body.style.overflow = "hidden"
    botaoFecharRef.current?.focus()

    return () => {
      document.body.style.overflow = overflowAnterior
      focoAnterior?.focus?.()
    }
  }, [])

  useEffect(() => {
    const aoTeclar = (e) => {
      if (e.key === "Escape") {
        onFechar()
      } else if (e.key === "ArrowLeft" && total > 1) {
        irPara(indice - 1)
      } else if (e.key === "ArrowRight" && total > 1) {
        irPara(indice + 1)
      } else if (e.key === "Tab") {
        const botoes = [...dialogoRef.current.querySelectorAll("button")]
        const primeiro = botoes[0]
        const ultimo = botoes[botoes.length - 1]
        if (!dialogoRef.current.contains(document.activeElement)) {
          e.preventDefault()
          primeiro.focus()
        } else if (e.shiftKey && document.activeElement === primeiro) {
          e.preventDefault()
          ultimo.focus()
        } else if (!e.shiftKey && document.activeElement === ultimo) {
          e.preventDefault()
          primeiro.focus()
        }
      }
    }

    window.addEventListener("keydown", aoTeclar)
    return () => window.removeEventListener("keydown", aoTeclar)
  })

  useEffect(() => {
    if (total < 2) return
    [indice - 1, indice + 1].forEach((i) => {
      const imagem = new Image()
      imagem.src = fotos[(i + total) % total]
    })
  }, [indice, total, fotos])

  const aoTocar = (e) => {
    toqueInicialX.current = e.touches[0].clientX
  }

  const aoSoltar = (e) => {
    if (toqueInicialX.current === null || total < 2) return
    const diferenca = e.changedTouches[0].clientX - toqueInicialX.current
    toqueInicialX.current = null
    if (Math.abs(diferenca) < 50) return
    irPara(diferenca > 0 ? indice - 1 : indice + 1)
  }

  return (
    <div
      ref={dialogoRef}
      className="lightbox"
      role="dialog"
      aria-modal="true"
      aria-label="Foto em tela cheia"
      onClick={(e) => {
        if (e.target === e.currentTarget) onFechar()
      }}
      onTouchStart={aoTocar}
      onTouchEnd={aoSoltar}
    >
      <button
        ref={botaoFecharRef}
        type="button"
        className="lightbox_botao lightbox_fechar"
        aria-label="Fechar"
        onClick={onFechar}
      >
        <svg viewBox="0 0 24 24" aria-hidden="true">
          <line x1="5" y1="5" x2="19" y2="19" />
          <line x1="19" y1="5" x2="5" y2="19" />
        </svg>
      </button>

      {total > 1 && (
        <button
          type="button"
          className="lightbox_botao lightbox_seta lightbox_seta--esquerda"
          aria-label="Foto anterior"
          onClick={() => irPara(indice - 1)}
        >
          <svg viewBox="0 0 24 24" aria-hidden="true">
            <polyline points="15,4 7,12 15,20" />
          </svg>
        </button>
      )}

      <img
        className="lightbox_imagem"
        src={fotos[indice]}
        alt={`Foto ${indice + 1} de ${total}`}
        draggable="false"
      />

      {total > 1 && (
        <button
          type="button"
          className="lightbox_botao lightbox_seta lightbox_seta--direita"
          aria-label="Próxima foto"
          onClick={() => irPara(indice + 1)}
        >
          <svg viewBox="0 0 24 24" aria-hidden="true">
            <polyline points="9,4 17,12 9,20" />
          </svg>
        </button>
      )}

      <p className="lightbox_contador">
        {indice + 1} / {total}
      </p>
    </div>
  )
}

export default Lightbox
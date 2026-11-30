export const SLUGS_FORMACAO_GERAL = [
  "linguagens",
  "ciencias-humanas",
  "ciencias-natureza",
  "matematica",
]

// As 8 matérias técnicas.
export const SECOES_TECNICAS = [
  { chave: "projetos", titulo: "Projetos desenvolvidos" },
  { chave: "codigos", titulo: "Códigos produzidos" },
  {
    chave: "fotos",
    titulo: "Registros fotográficos",
    tipo: "fotos",
    rotuloAdmin: "Registros fotográficos (imagens)",
  },
  { chave: "relatorios", titulo: "Relatórios técnicos" },
  { chave: "aprendizagens", titulo: "Aprendizagens construídas" },
  { chave: "competencias", titulo: "Competências desenvolvidas" },
  { chave: "autoavaliacao", titulo: "Autoavaliação" },
]

// Linguagens, Ciências Humanas, Ciências da Natureza e Matemática.
export const SECOES_FORMACAO_GERAL = [
  { chave: "fundamentosTeoricos", titulo: "Fundamentos Teóricos" },
  { chave: "participacaoSalaAula", titulo: "Participação em Sala de Aula" },
  {
    chave: "fotos",
    titulo: "Projetos e Trabalhos Desenvolvidos",
    tipo: "fotos",
    rotuloAdmin: "Projetos e Trabalhos Desenvolvidos (fotos)",
  },
  { chave: "reflexaoCritica", titulo: "Reflexão Crítica" },
  { chave: "conexoesInterdisciplinares", titulo: "Conexões Interdisciplinares" },
  { chave: "aprendizadosVida", titulo: "Aprendizados da Escola para a Vida" },
]

export const ehFormacaoGeral = (slug) => SLUGS_FORMACAO_GERAL.includes(slug)

export const secoesDaMateria = (slug) =>
  ehFormacaoGeral(slug) ? SECOES_FORMACAO_GERAL : SECOES_TECNICAS
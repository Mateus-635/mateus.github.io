import { DataTypes } from "sequelize"
import sequelize from "../config/database.js"

const Materia = sequelize.define("Materia", {
    id: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true
    },
    nome: {
        type: DataTypes.STRING(100),
        allowNull: false
    },
    slug: {
        type: DataTypes.STRING(100),
        allowNull: false,
        unique: true
    },
    spriteIcon: {
        type: DataTypes.STRING(255),
        allowNull: false,
        defaultValue: "Mega_Man_Mugshot.png",
        field: "sprite_icon"
    },
    projetos: {
        type: DataTypes.TEXT("long")
    },
    codigos: {
        type: DataTypes.TEXT("long")
    },
    fotos: {
        type: DataTypes.TEXT("long")
    },
    relatorios: {
        type: DataTypes.TEXT("long")
    },
    aprendizagens: {
        type: DataTypes.TEXT("long")
    },
    competencias: {
        type: DataTypes.TEXT("long")
    },
    autoavaliacao: {
        type: DataTypes.TEXT("long")
    },
    fundamentosTeoricos: {
        type: DataTypes.TEXT("long"),
        field: "fundamentos_teoricos"
    },
    participacaoSalaAula: {
        type: DataTypes.TEXT("long"),
        field: "participacao_sala_aula"
    },
    reflexaoCritica: {
        type: DataTypes.TEXT("long"),
        field: "reflexao_critica"
    },
    conexoesInterdisciplinares: {
        type: DataTypes.TEXT("long"),
        field: "conexoes_interdisciplinares"
    },
    aprendizadosVida: {
        type: DataTypes.TEXT("long"),
        field: "aprendizados_vida"
    },
    professorId: {
        type: DataTypes.INTEGER,
        allowNull: true
    }
}, {
    tableName: "materias"
})

export default Materia
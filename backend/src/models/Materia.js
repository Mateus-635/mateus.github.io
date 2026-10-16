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
    descricaoIntroducao: {
        type: DataTypes.TEXT,
        field: "descricao_introducao"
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
    professorId: {
        type: DataTypes.INTEGER,
        allowNull: true
    }
}, {
    tableName: "materias"
})

export default Materia
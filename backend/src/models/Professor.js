import { DataTypes } from "sequelize";
import sequelize from "../config/database.js";

const Professor = sequelize.define("Professor", {
    id: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true
    },
    nome: {
        type: DataTypes.STRING(100),
        allowNull: false
    }
}, {
    tableName: "professores"
})

export default Professor
import jwt from "jsonwebtoken"

export const login = (req, res) => {
    const { usuario, senha } = req.body

    if (!usuario || !senha || usuario !== process.env.ADMIN_USER || senha !== process.env.ADMIN_PASS) {
        return res.status(401).json({ error: "Usuário ou senha inválidos" })
    }

    const token = jwt.sign(
        { usuario },
        process.env.JWT_SECRET,
        { expiresIn: "8h" }
    )

    return res.status(200).json({ token })
}
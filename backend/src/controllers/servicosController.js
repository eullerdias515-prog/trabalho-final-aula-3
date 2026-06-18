const listar = (req, res) => {
    res.json([
        { id: 1, nome: "Banho" },
        { id: 2, nome: "Tosa" }
    ]);
};

module.exports = { listar };
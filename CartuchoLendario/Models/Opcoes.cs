namespace CartuchoLendario.Models;

// Listas fixas usadas nos <InputSelect> dos formulários e nos filtros.
public static class Opcoes
{
    public static readonly string[] Condicoes = ["Novo", "Seminovo", "Usado"];

    public static readonly string[] Fabricantes = ["Sony", "Nintendo", "Microsoft", "Sega", "Atari", "Outro"];

    public static readonly string[] Generos =
        ["Ação", "Aventura", "RPG", "Esporte", "Corrida", "Luta", "Plataforma", "Tiro", "Estratégia", "Terror", "Outro"];
}

using System.ComponentModel.DataAnnotations;
using CartuchoLendario.Validacoes;

namespace CartuchoLendario.Models;

// Videogame = o console (PlayStation 5, Super Nintendo...).
// É vendido na loja E serve de plataforma para os jogos:
// um Videogame tem VÁRIOS Jogos.
public class Videogame
{
    public int Id { get; set; }

    [Required(ErrorMessage = "O nome do videogame é obrigatório.")]
    [StringLength(80, ErrorMessage = "O nome deve ter no máximo 80 caracteres.")]
    public string Nome { get; set; } = string.Empty;

    [Required(ErrorMessage = "Escolha o fabricante.")]
    public string Fabricante { get; set; } = string.Empty;

    // Regra própria: ano entre 1970 e o ano atual (Validacoes/AnoValidoAttribute).
    [AnoValido(1970)]
    public int AnoLancamento { get; set; } = DateTime.Today.Year;

    [Range(0.01, 100000, ErrorMessage = "O preço deve estar entre R$ 0,01 e R$ 100.000,00.")]
    public decimal Preco { get; set; }

    [Range(0, 9999, ErrorMessage = "O estoque deve estar entre 0 e 9999 unidades.")]
    public int Estoque { get; set; }

    [Required(ErrorMessage = "Escolha a condição.")]
    public string Condicao { get; set; } = "Novo";

    // Item raro ganha selo dourado na vitrine.
    public bool Raro { get; set; }

    [RegularExpression(@"^(https?://\S+|/imagens/[\w.-]+)$", ErrorMessage = "Use um link (https://...) ou uma imagem da pasta do projeto (/imagens/nome.png).")]
    [StringLength(500)]
    public string? ImagemUrl { get; set; }

    public List<Jogo> Jogos { get; set; } = [];
}

using System.ComponentModel.DataAnnotations;
using CartuchoLendario.Validacoes;

namespace CartuchoLendario.Models;

// Jogo = o produto principal da loja. Ele liga as TRÊS tabelas:
//   Videogame  (1) ---- (N) Jogo   -> em qual console o jogo roda
//   Fornecedor (1) ---- (N) Jogo   -> quem vendeu o jogo para a loja
public class Jogo
{
    public int Id { get; set; }

    [Required(ErrorMessage = "O título do jogo é obrigatório.")]
    [StringLength(100, ErrorMessage = "O título deve ter no máximo 100 caracteres.")]
    public string Titulo { get; set; } = string.Empty;

    [Required(ErrorMessage = "Escolha o gênero.")]
    public string Genero { get; set; } = string.Empty;

    [AnoValido(1970)]
    public int AnoLancamento { get; set; } = DateTime.Today.Year;

    // Faixa de valores (o InputMoeda cuida da máscara R$).
    [Range(0.01, 50000, ErrorMessage = "O preço deve estar entre R$ 0,01 e R$ 50.000,00.")]
    public decimal Preco { get; set; }

    [Range(0, 9999, ErrorMessage = "O estoque deve estar entre 0 e 9999 unidades.")]
    public int Estoque { get; set; }

    [Required(ErrorMessage = "Escolha a condição.")]
    public string Condicao { get; set; } = "Novo";

    public bool Raro { get; set; }

    [StringLength(500, ErrorMessage = "A descrição deve ter no máximo 500 caracteres.")]
    public string? Descricao { get; set; }

    [RegularExpression(@"^(https?://\S+|/imagens/[\w.-]+)$", ErrorMessage = "Use um link (https://...) ou uma imagem da pasta do projeto (/imagens/nome.jpg).")]
    [StringLength(500)]
    public string? ImagemUrl { get; set; }

    // Chaves estrangeiras. Começam em 0 = "nada escolhido"; o Range obriga a escolher.
    [Range(1, int.MaxValue, ErrorMessage = "Selecione o videogame.")]
    public int VideogameId { get; set; }

    [Range(1, int.MaxValue, ErrorMessage = "Selecione o fornecedor.")]
    public int FornecedorId { get; set; }

    // Navegações: carregadas com Include para mostrar os NOMES, e não os Ids.
    public Videogame? Videogame { get; set; }
    public Fornecedor? Fornecedor { get; set; }
}

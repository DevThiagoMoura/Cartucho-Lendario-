using System.ComponentModel.DataAnnotations;

namespace CartuchoLendario.Models;

// Fornecedor = empresa que vende jogos para a loja.
// Um Fornecedor tem VÁRIOS Jogos (lado "1" da relação 1:N).
public class Fornecedor
{
    public int Id { get; set; }

    [Required(ErrorMessage = "O nome do fornecedor é obrigatório.")]
    [StringLength(100, MinimumLength = 3, ErrorMessage = "O nome deve ter entre 3 e 100 caracteres.")]
    public string Nome { get; set; } = string.Empty;

    // A máscara (InputMascara) monta o formato; esta regra confere o resultado.
    [Required(ErrorMessage = "O CNPJ é obrigatório.")]
    [RegularExpression(@"^\d{2}\.\d{3}\.\d{3}/\d{4}-\d{2}$", ErrorMessage = "Use o formato 00.000.000/0000-00.")]
    public string Cnpj { get; set; } = string.Empty;

    [Required(ErrorMessage = "O e-mail é obrigatório.")]
    [EmailAddress(ErrorMessage = "Informe um e-mail válido (ex.: contato@empresa.com).")]
    [StringLength(120, ErrorMessage = "O e-mail deve ter no máximo 120 caracteres.")]
    public string Email { get; set; } = string.Empty;

    [Required(ErrorMessage = "O telefone é obrigatório.")]
    [RegularExpression(@"^\(\d{2}\) \d{4,5}-\d{4}$", ErrorMessage = "Use o formato (11) 98765-4321.")]
    public string Telefone { get; set; } = string.Empty;

    [StringLength(60, ErrorMessage = "A cidade deve ter no máximo 60 caracteres.")]
    public string? Cidade { get; set; }

    // Navegação: os jogos que este fornecedor entregou.
    public List<Jogo> Jogos { get; set; } = [];
}

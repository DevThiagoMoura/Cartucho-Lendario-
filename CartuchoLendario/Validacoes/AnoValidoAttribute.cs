using System.ComponentModel.DataAnnotations;

namespace CartuchoLendario.Validacoes;

// Validação personalizada: o ano precisa estar entre um mínimo e o ano atual.
// Diferente do [Range], o limite de cima muda sozinho a cada ano.
// Uso: [AnoValido(1970)]
public class AnoValidoAttribute(int anoMinimo) : ValidationAttribute
{
    protected override ValidationResult? IsValid(object? value, ValidationContext context)
    {
        if (value is not int ano) return ValidationResult.Success;

        var anoAtual = DateTime.Today.Year;
        if (ano < anoMinimo || ano > anoAtual)
        {
            return new ValidationResult(
                $"O ano deve estar entre {anoMinimo} e {anoAtual}.",
                [context.MemberName!]);
        }

        return ValidationResult.Success;
    }
}

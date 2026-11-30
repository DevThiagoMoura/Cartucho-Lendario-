// Máscaras dos campos de formulário.
// Qualquer <input data-mascara="..."> é formatado enquanto o usuário digita.
// Quem gera esse atributo são os componentes InputMascara e InputMoeda (pasta Components).
// O Blazor recebe o texto JÁ formatado no evento "change" e o DataAnnotations confere o formato.
(function () {
    const soDigitos = (texto) => texto.replace(/\D/g, "");

    const mascaras = {
        // (11) 3456-7890  ou  (11) 98765-4321
        telefone(valor) {
            const d = soDigitos(valor).slice(0, 11);
            if (d.length === 0) return "";
            if (d.length <= 2) return `(${d}`;
            if (d.length <= 6) return `(${d.slice(0, 2)}) ${d.slice(2)}`;
            if (d.length <= 10) return `(${d.slice(0, 2)}) ${d.slice(2, 6)}-${d.slice(6)}`;
            return `(${d.slice(0, 2)}) ${d.slice(2, 7)}-${d.slice(7)}`;
        },

        // 12.345.678/0001-90
        cnpj(valor) {
            const d = soDigitos(valor).slice(0, 14);
            return d
                .replace(/^(\d{2})(\d)/, "$1.$2")
                .replace(/^(\d{2})\.(\d{3})(\d)/, "$1.$2.$3")
                .replace(/\.(\d{3})(\d)/, ".$1/$2")
                .replace(/(\d{4})(\d)/, "$1-$2");
        },

        // E-mail: sem espaços e em minúsculas.
        email(valor) {
            return valor.replace(/\s/g, "").toLowerCase();
        },

        // Dinheiro estilo app de banco: os dígitos entram pela direita.
        // 1 -> 0,01   123 -> 1,23   123456 -> 1.234,56
        moeda(valor) {
            const d = soDigitos(valor).slice(0, 10);
            const centavos = parseInt(d || "0", 10);
            return (centavos / 100).toLocaleString("pt-BR", {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            });
        }
    };

    // Um único "ouvinte" no documento inteiro: funciona também para os campos
    // que o Blazor desenha depois que a página já carregou.
    document.addEventListener("input", (evento) => {
        const campo = evento.target;
        const tipo = campo?.dataset?.mascara;
        if (!tipo || !mascaras[tipo]) return;

        const formatado = mascaras[tipo](campo.value);
        if (formatado !== campo.value) campo.value = formatado;
    });
})();

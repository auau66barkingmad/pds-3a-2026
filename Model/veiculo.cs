using System.ComponentModel.DataAnnotations;

namespace AppWebExemplo.Model
{
    public class Veiculo
    {
        public int Id { get; set; }

        [Required(ErrorMessage = "A placa é obrigatória.")]
        [StringLength(10)]
        public string Placa { get; set; } = string.Empty;

        [Required(ErrorMessage = "A marca é obrigatória.")]
        [StringLength(100)]
        public string Marca { get; set; } = string.Empty;

        [Required(ErrorMessage = "O modelo é obrigatório.")]
        [StringLength(100)]
        public string Modelo { get; set; } = string.Empty;

        [Required(ErrorMessage = "O ano é obrigatório.")]
        [Range(1886, 2100, ErrorMessage = "Informe um ano válido.")]
        public int? Ano { get; set; }

        [Required(ErrorMessage = "A cor é obrigatória.")]
        [StringLength(50, ErrorMessage = "A cor deve ter no máximo 50 caracteres.")]
        public string Cor { get; set; } = string.Empty;

        [Required(ErrorMessage = "O combustível é obrigatório.")]
        [StringLength(30, ErrorMessage = "O combustível deve ter no máximo 30 caracteres.")]
        public string Combustivel { get; set; } = string.Empty;

        [Required(ErrorMessage = "A quilometragem é obrigatória.")]
        [Range(0, 99999999, ErrorMessage = "Informe uma quilometragem válida.")]
        public int? Quilometragem { get; set; }

        [Required(ErrorMessage = "O valor é obrigatório.")]
        [Range(typeof(decimal), "0.01", "999999999", ParseLimitsInInvariantCulture = true, ErrorMessage = "Informe um valor maior que zero.")]
        public decimal? Valor { get; set; }
    }
}
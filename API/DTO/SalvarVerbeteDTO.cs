using System.ComponentModel.DataAnnotations;

namespace ygareanDicionary.API.DTO {
    public class SalvarVerbeteDTO {
        [Required]
        public required string Termo { get; set; }
        [Required]
        public required string Classe { get; set; }
        [Required]
        public required string Significado { get; set; }
        public string? Etimologia { get; set; } 


    }
}

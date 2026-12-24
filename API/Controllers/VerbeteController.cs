using Microsoft.AspNetCore.Mvc;
using ygareanDicionary.API.DTO;
using ygareanDicionary.API.Returns;
using ygareanDicionary.API.Services;
using ygareanDicionary.Util;
using ygareanDicionary.Verbetes;

namespace ygareanDicionary.API.Controllers {

    [ApiController]
    [Route("api/Dictionary/words")]
    public class VerbeteController:ControllerBase {

        private readonly VerbeteServices _services;
        private readonly ILogger<VerbeteController> _logger;

        

        public VerbeteController(ILogger<VerbeteController>logger,VerbeteServices services) {
            _services = services;
            _logger = logger;
        }



        [HttpGet]
        public IActionResult Listar([FromQuery] BuscarVerbeteDTO dto) {

            return Ok(_services.Listar(dto));

        }

        [HttpGet("{id:int}")]
        public IActionResult BuscarID([FromRoute] int id) {

            Verbete? word = _services.BuscarVerbete(id);

            if(word != null) {
                return Ok(word);
            }
            return NotFound("Não foi encontrada uma palavra com este ID, tente outro!");
            
        }

        [HttpPost]
        public IActionResult Cadastrar([FromBody] SalvarVerbeteDTO dto) {

            if(dto == null) return BadRequest("O objeto não pode ser nulo!");

            var resultado = _services.CadastrarVerbete(dto);

            //if(resultado.Conteudo == null) return StatusCode(500,"Erro interno: Conteúdo nulo.");

            return resultado.Retorno switch {

                StatusOperacao.Duplicado => Conflict($"Já existe um verbete com os mesmos dados para o termo {dto.Termo}."),
                StatusOperacao.Sucesso when resultado.Conteudo!=null => CreatedAtAction(nameof(BuscarID),new {id=resultado.Conteudo.Id},resultado.Conteudo),
                _ => StatusCode(500,"Resultado inesperado da operação.")

            };



        }

        [HttpPut("{id:int}")]
        public IActionResult Atualizar([FromBody] SalvarVerbeteDTO dto,[FromRoute] int id) {

            if(dto == null) return BadRequest("Não é possível atualizar sem informar nenhum dado de atualização!");
            
            
            var resultado = _services.AtualizaVerbete(dto,id);

            return resultado.Retorno switch {
                StatusOperacao.Duplicado => Conflict($"Já existe um verbete com os mesmos dados para o termo {dto.Termo}."),
                StatusOperacao.NaoEncontrado=>NotFound("Não foi encontrado o registro para atualizar. Verifique!"),
                StatusOperacao.Sucesso => Ok(resultado.Conteudo),

                _ => StatusCode(500,"Resultado inesperado da operação.")
            };

            

        }

        [HttpDelete("{id:int}")]
        public IActionResult Deletar([FromRoute] int id) {
            
            bool resultado = _services.DeletaVerbete(id);

            if(!resultado) return NotFound("Verbete não encontrado.");
            return NoContent();



        }






    }
}

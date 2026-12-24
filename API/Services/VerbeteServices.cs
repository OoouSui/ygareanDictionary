using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ygareanDicionary.API.Controllers;
using ygareanDicionary.API.DTO;
using ygareanDicionary.API.Returns;
using ygareanDicionary.Data;
using ygareanDicionary.Util;
using ygareanDicionary.Verbetes;

namespace ygareanDicionary.API.Services {
    public class VerbeteServices {

        
        private readonly DictionaryContext _context;

        public VerbeteServices(DictionaryContext context) {

            _context = context;

        }



        public IReadOnlyList<Verbete>? Listar(BuscarVerbeteDTO dto) {

            if(dto.Termo == null && dto.Classe == null&&dto.Significado==null) return null;

            var consulta = _context.Verbetes.AsQueryable();

            if(dto.Termo!=null)consulta = consulta.Where(v => v.Termo == dto.Termo);
            if(dto.Classe!=null)consulta = consulta.Where(v => v.Classe == dto.Classe);
            if(dto.Significado != null) consulta = consulta.Where(v => v.Significado == dto.Significado);

            Console.WriteLine(consulta.ToQueryString());
            var resultado = consulta.ToList();

            return resultado;

        }

        public Verbete? BuscarVerbete(int id) {
            return _context.Verbetes.FirstOrDefault(v => v.Id == id);
        }

        
        public TipoDeRetorno<Verbete> CadastrarVerbete(SalvarVerbeteDTO dto) {

            if(VerificaDuplicados(dto)) return new TipoDeRetorno<Verbete>(StatusOperacao.Duplicado);

            Verbete newPalavra = new Verbete(
                0,
                dto.Termo,
                dto.Classe,
                dto.Significado,
                dto.Etimologia

                );

            _context.Verbetes.Add(newPalavra);

            _context.SaveChanges();

            return new TipoDeRetorno<Verbete>(StatusOperacao.Sucesso,newPalavra);
         
        }

        public TipoDeRetorno<Verbete> AtualizaVerbete(SalvarVerbeteDTO dto, int id) {

            Verbete? palavra = BuscarVerbete(id);

            if(palavra == null) return new TipoDeRetorno<Verbete>(StatusOperacao.NaoEncontrado);

            if(VerificaDuplicados(dto,id))return new TipoDeRetorno<Verbete>(StatusOperacao.Duplicado);
            

            palavra.AlteraVerbete(
                dto.Termo,
                dto.Significado,
                dto.Classe,
                dto.Etimologia);

            _context.SaveChanges();

            return new TipoDeRetorno<Verbete>(StatusOperacao.Sucesso,palavra);

        }

        public bool DeletaVerbete(int id) {
            Verbete? busca = BuscarVerbete(id);

            if(busca == null) return false;

            _context.Remove(busca);
            _context.SaveChanges();
            
            return true;
            
        }

        private bool VerificaDuplicados(SalvarVerbeteDTO dto,int? id=null) {
            bool isDuplicate = _context.Verbetes.Any(v => (
                v.Id!=id&&
                v.Termo == dto.Termo
                &&v.Classe==dto.Classe
                &&v.Significado==dto.Significado));
            
            return isDuplicate;

        }

    }
}

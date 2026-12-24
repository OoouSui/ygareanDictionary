    using Microsoft.AspNetCore.Authentication.Cookies;
    using ygareanDicionary.API.DTO;

    namespace ygareanDicionary.Verbetes {
        public class Verbete {

            public int Id { get; private set; }
            public string Termo  { get; private set; }
            public string Significado { get; private set; }
            public string Classe { get; private set; }
            public string? Etimologia { get; private set; } 

            public Verbete(int id,string termo,string classe,string significado,string? etimologia=null) {
                Id = id;
                Termo = termo;
                Significado = significado;
                Classe = classe;
                Etimologia = etimologia;
            }

            public void AlteraVerbete(string termo,string significado,string classe,string? etimologia=null) {

                Termo = termo??Termo;
                Significado = significado??Significado;
                Classe = classe??Classe;
                Etimologia = etimologia??Etimologia;

            }




        }
    }

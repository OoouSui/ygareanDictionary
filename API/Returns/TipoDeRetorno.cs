using ygareanDicionary.Util;

namespace ygareanDicionary.API.Returns {
    public class TipoDeRetorno<T> where T:class {

        public StatusOperacao Retorno { get; }

        public T? Conteudo { get; }

        public TipoDeRetorno(StatusOperacao retorno,T? conteudo = null) {

            Retorno = retorno;
            Conteudo = conteudo;

        }

    }
}

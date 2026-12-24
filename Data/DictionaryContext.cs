using Microsoft.EntityFrameworkCore;
using ygareanDicionary.Verbetes;

namespace ygareanDicionary.Data {
    public class DictionaryContext:DbContext {

        public DbSet<Verbete> Verbetes { get; set; }

        public DictionaryContext(DbContextOptions<DictionaryContext> contextOptions) : base(contextOptions) {

        }






    }
}

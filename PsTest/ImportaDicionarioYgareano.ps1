# Importacao do Dicionario/gramatica Ygareana - 2026-12-24
# Windows PowerShell 5.1+ | UTF-8 com BOM
# Fonte: https://docs.google.com/document/d/10inUh23oBQkQ6vBdYBoT0-b45eqIwAYGek7fnHByo0A/edit
# Exclui frases de exemplo; inclui palavras, expressoes e marcadores definidos.
# Nao atualiza nem exclui registros existentes.

param(
    [string]$Uri = "http://localhost:5226/api/dictionary/words",
    [switch]$Previa
)

$verbetes = @'
[
  {
    "termo": "ÿi'rän",
    "classe": "Verbo",
    "significado": "Existir / haver / estar localizado | Verbo existencial/locativo",
    "etimologia": null
  },
  {
    "termo": "raxük",
    "classe": "Verbo",
    "significado": "Comer",
    "etimologia": null
  },
  {
    "termo": "xü'ran",
    "classe": "Verbo",
    "significado": "Ter / possuir",
    "etimologia": null
  },
  {
    "termo": "rakün",
    "classe": "Verbo",
    "significado": "Estar em um estado | Verbo de estado",
    "etimologia": null
  },
  {
    "termo": "ku'rat",
    "classe": "Verbo",
    "significado": "Ir | Verbo de movimento",
    "etimologia": null
  },
  {
    "termo": "ku'rit",
    "classe": "Verbo",
    "significado": "Voltar | Verbo de movimento",
    "etimologia": null
  },
  {
    "termo": "xanat",
    "classe": "Verbo",
    "significado": "Chegar | Verbo de movimento",
    "etimologia": null
  },
  {
    "termo": "sü'ran",
    "classe": "Verbo",
    "significado": "Querer",
    "etimologia": null
  },
  {
    "termo": "ük",
    "classe": "Verbo",
    "significado": "Poder",
    "etimologia": null
  },
  {
    "termo": "üra",
    "classe": "Verbo",
    "significado": "Precisar",
    "etimologia": null
  },
  {
    "termo": "küro",
    "classe": "Verbo",
    "significado": "Dar",
    "etimologia": null
  },
  {
    "termo": "müxat",
    "classe": "Verbo",
    "significado": "Receber",
    "etimologia": null
  },
  {
    "termo": "müxün",
    "classe": "Verbo",
    "significado": "Enviar",
    "etimologia": null
  },
  {
    "termo": "näkit",
    "classe": "Verbo",
    "significado": "Comprar",
    "etimologia": null
  },
  {
    "termo": "kazü",
    "classe": "Verbo",
    "significado": "Vender",
    "etimologia": null
  },
  {
    "termo": "zunam",
    "classe": "Verbo",
    "significado": "Emprestar",
    "etimologia": null
  },
  {
    "termo": "näxün",
    "classe": "Verbo",
    "significado": "Devolver",
    "etimologia": null
  },
  {
    "termo": "'rümo",
    "classe": "Verbo",
    "significado": "Trocar / permutar",
    "etimologia": null
  },
  {
    "termo": "zämu",
    "classe": "Verbo",
    "significado": "Perguntar",
    "etimologia": null
  },
  {
    "termo": "tunak",
    "classe": "Verbo",
    "significado": "Responder",
    "etimologia": null
  },
  {
    "termo": "ka'run",
    "classe": "Verbo",
    "significado": "Pegar / tomar",
    "etimologia": null
  },
  {
    "termo": "zämei",
    "classe": "Verbo",
    "significado": "Lembrar / recordar",
    "etimologia": null
  },
  {
    "termo": "müxeri",
    "classe": "Verbo",
    "significado": "Esquecer",
    "etimologia": null
  },
  {
    "termo": "zukem",
    "classe": "Verbo",
    "significado": "Pensar",
    "etimologia": null
  },
  {
    "termo": "zä'run",
    "classe": "Verbo",
    "significado": "Achar / supor / ter uma opinião",
    "etimologia": null
  },
  {
    "termo": "zämit",
    "classe": "Verbo",
    "significado": "Sentir",
    "etimologia": null
  },
  {
    "termo": "sahüt",
    "classe": "Verbo",
    "significado": "Perceber / notar",
    "etimologia": null
  },
  {
    "termo": "mükan",
    "classe": "Verbo",
    "significado": "Saber",
    "etimologia": null
  },
  {
    "termo": "neren",
    "classe": "Verbo",
    "significado": "Conhecer",
    "etimologia": null
  },
  {
    "termo": "däruk",
    "classe": "Verbo",
    "significado": "Correr",
    "etimologia": null
  },
  {
    "termo": "säku",
    "classe": "Verbo",
    "significado": "Andar / caminhar",
    "etimologia": null
  },
  {
    "termo": "tärat",
    "classe": "Verbo",
    "significado": "Pular / saltar",
    "etimologia": null
  },
  {
    "termo": "sa'rat",
    "classe": "Verbo",
    "significado": "Quebrar / romper",
    "etimologia": null
  },
  {
    "termo": "s'irun",
    "classe": "Verbo",
    "significado": "Tentar",
    "etimologia": null
  },
  {
    "termo": "xäri",
    "classe": "Verbo",
    "significado": "Abrir",
    "etimologia": null
  },
  {
    "termo": "s'ani",
    "classe": "Verbo",
    "significado": "Fechar",
    "etimologia": null
  },
  {
    "termo": "dühan",
    "classe": "Verbo",
    "significado": "Falar / dizer verbalmente",
    "etimologia": null
  },
  {
    "termo": "hürekan",
    "classe": "Verbo",
    "significado": "Lançar / arremessar",
    "etimologia": null
  },
  {
    "termo": "zohit",
    "classe": "Verbo",
    "significado": "Acertar / atingir",
    "etimologia": null
  },
  {
    "termo": "häÿit",
    "classe": "Verbo",
    "significado": "Explodir / estourar / romper violentamente",
    "etimologia": null
  },
  {
    "termo": "däzoita",
    "classe": "Verbo",
    "significado": "Espalhar / dispersar",
    "etimologia": null
  },
  {
    "termo": "xairenzu",
    "classe": "Verbo",
    "significado": "Concentrar / acumular / reunir em um ponto",
    "etimologia": null
  },
  {
    "termo": "zairat",
    "classe": "Verbo",
    "significado": "Pressionar / comprimir",
    "etimologia": null
  },
  {
    "termo": "sohena",
    "classe": "Verbo",
    "significado": "Expandir",
    "etimologia": null
  },
  {
    "termo": "su'ranet",
    "classe": "Verbo",
    "significado": "Envolver / cobrir",
    "etimologia": null
  },
  {
    "termo": "soÿa",
    "classe": "Verbo",
    "significado": "Molhar",
    "etimologia": null
  },
  {
    "termo": "dehü",
    "classe": "Verbo",
    "significado": "Pesar / ter peso",
    "etimologia": null
  },
  {
    "termo": "xahü",
    "classe": "Verbo",
    "significado": "Fortalecer / reforçar / tornar resistente",
    "etimologia": null
  },
  {
    "termo": "zesem",
    "classe": "Verbo",
    "significado": "Aliviar / tornar leve",
    "etimologia": null
  },
  {
    "termo": "düri",
    "classe": "Verbo",
    "significado": "Dormir",
    "etimologia": null
  },
  {
    "termo": "tahan",
    "classe": "Verbo",
    "significado": "Continuar / prosseguir",
    "etimologia": null
  },
  {
    "termo": "tanühan",
    "classe": "Verbo",
    "significado": "Parar / cessar",
    "etimologia": null
  },
  {
    "termo": "heinat",
    "classe": "Verbo",
    "significado": "Ver / enxergar / perceber visualmente",
    "etimologia": null
  },
  {
    "termo": "h'raÿi",
    "classe": "Verbo",
    "significado": "Entender / compreender; raiz independente.",
    "etimologia": null
  },
  {
    "termo": "taÿük",
    "classe": "Substantivo",
    "significado": "Pedra",
    "etimologia": null
  },
  {
    "termo": "taÿürit",
    "classe": "Substantivo",
    "significado": "Quartzo",
    "etimologia": null
  },
  {
    "termo": "xa'rin",
    "classe": "Substantivo",
    "significado": "Pessoa",
    "etimologia": null
  },
  {
    "termo": "ÿexün",
    "classe": "Substantivo",
    "significado": "Água",
    "etimologia": null
  },
  {
    "termo": "kazui",
    "classe": "Substantivo",
    "significado": "Casa",
    "etimologia": null
  },
  {
    "termo": "mü'ra",
    "classe": "Substantivo",
    "significado": "Carne",
    "etimologia": null
  },
  {
    "termo": "nirän",
    "classe": "Substantivo",
    "significado": "Porta",
    "etimologia": null
  },
  {
    "termo": "tänau",
    "classe": "Substantivo",
    "significado": "Criança",
    "etimologia": null
  },
  {
    "termo": "heto",
    "classe": "Substantivo",
    "significado": "Coisa / objeto",
    "etimologia": null
  },
  {
    "termo": "nedi",
    "classe": "Substantivo",
    "significado": "Alimento / comida",
    "etimologia": null
  },
  {
    "termo": "teho",
    "classe": "Substantivo",
    "significado": "Fogo",
    "etimologia": null
  },
  {
    "termo": "heÿo",
    "classe": "Substantivo",
    "significado": "Roupa / vestimenta",
    "etimologia": null
  },
  {
    "termo": "neiot",
    "classe": "Substantivo",
    "significado": "Luz",
    "etimologia": null
  },
  {
    "termo": "sekit",
    "classe": "Substantivo",
    "significado": "Ferramenta",
    "etimologia": null
  },
  {
    "termo": "natiÿ",
    "classe": "Substantivo",
    "significado": "Terra",
    "etimologia": null
  },
  {
    "termo": "s'eak",
    "classe": "Substantivo",
    "significado": "Recipiente / vasilha",
    "etimologia": null
  },
  {
    "termo": "s'eak'nedi",
    "classe": "Substantivo",
    "significado": "Tigela ou pote usado para servir comida e comer diretamente dele",
    "etimologia": null
  },
  {
    "termo": "sekit'raxük",
    "classe": "Substantivo",
    "significado": "Talher, utensílio de mão usado para comer",
    "etimologia": null
  },
  {
    "termo": "zoit",
    "classe": "Substantivo",
    "significado": "Caminho / rua",
    "etimologia": null
  },
  {
    "termo": "zühin",
    "classe": "Substantivo",
    "significado": "Lugar / local",
    "etimologia": null
  },
  {
    "termo": "t'ano",
    "classe": "Substantivo",
    "significado": "Corpo",
    "etimologia": null
  },
  {
    "termo": "hio",
    "classe": "Substantivo",
    "significado": "Mão",
    "etimologia": null
  },
  {
    "termo": "näi",
    "classe": "Substantivo",
    "significado": "Olho",
    "etimologia": null
  },
  {
    "termo": "düen",
    "classe": "Substantivo",
    "significado": "Nome",
    "etimologia": null
  },
  {
    "termo": "haumek",
    "classe": "Substantivo",
    "significado": "Trabalho",
    "etimologia": null
  },
  {
    "termo": "toÿek",
    "classe": "Substantivo",
    "significado": "Problema",
    "etimologia": null
  },
  {
    "termo": "närok",
    "classe": "Substantivo",
    "significado": "Árvore",
    "etimologia": null
  },
  {
    "termo": "s'ahena",
    "classe": "Substantivo",
    "significado": "Clorana",
    "etimologia": null
  },
  {
    "termo": "deonit",
    "classe": "Substantivo",
    "significado": "Esfera",
    "etimologia": null
  },
  {
    "termo": "heunka",
    "classe": "Substantivo",
    "significado": "Onda",
    "etimologia": null
  },
  {
    "termo": "xensa'ri",
    "classe": "Substantivo",
    "significado": "Estaca",
    "etimologia": null
  },
  {
    "termo": "soÿanet",
    "classe": "Substantivo",
    "significado": "Líquido",
    "etimologia": null
  },
  {
    "termo": "heiru",
    "classe": "Substantivo",
    "significado": "Cabelo da cabeça",
    "etimologia": null
  },
  {
    "termo": "nahe",
    "classe": "Substantivo",
    "significado": "Asa de um animal",
    "etimologia": null
  },
  {
    "termo": "ÿexünit",
    "classe": "Substantivo",
    "significado": "Nome próprio do mundo.",
    "etimologia": "Formado de ÿexün (água) e deonit (esfera), com o sentido de “esfera de água”."
  },
  {
    "termo": "rinuÿ",
    "classe": "Substantivo",
    "significado": "Idioma / língua, enquanto sistema de comunicação linguística",
    "etimologia": null
  },
  {
    "termo": "z'raxin",
    "classe": "Adjetivo",
    "significado": "Grande",
    "etimologia": null
  },
  {
    "termo": "s'üraÿ",
    "classe": "Adjetivo",
    "significado": "Pequeno",
    "etimologia": null
  },
  {
    "termo": "t'ümi",
    "classe": "Adjetivo",
    "significado": "Bom",
    "etimologia": null
  },
  {
    "termo": "üxei",
    "classe": "Adjetivo",
    "significado": "Ruim",
    "etimologia": null
  },
  {
    "termo": "xahüni",
    "classe": "Adjetivo",
    "significado": "Forte / resistente",
    "etimologia": null
  },
  {
    "termo": "zaire",
    "classe": "Adjetivo",
    "significado": "Fraco / frágil",
    "etimologia": null
  },
  {
    "termo": "xeikura",
    "classe": "Adjetivo",
    "significado": "Rápido / veloz",
    "etimologia": null
  },
  {
    "termo": "häsus'a",
    "classe": "Adjetivo",
    "significado": "Lento / vagaroso",
    "etimologia": null
  },
  {
    "termo": "t'aezak",
    "classe": "Adjetivo",
    "significado": "Quente",
    "etimologia": null
  },
  {
    "termo": "neihü",
    "classe": "Adjetivo",
    "significado": "Frio / gelado",
    "etimologia": null
  },
  {
    "termo": "dehüri",
    "classe": "Adjetivo",
    "significado": "Pesado",
    "etimologia": null
  },
  {
    "termo": "zesem'i",
    "classe": "Adjetivo",
    "significado": "Leve",
    "etimologia": null
  },
  {
    "termo": "xämunkit",
    "classe": "Adjetivo",
    "significado": "Duro / rígido",
    "etimologia": null
  },
  {
    "termo": "zeomi",
    "classe": "Adjetivo",
    "significado": "Macio / mole",
    "etimologia": null
  },
  {
    "termo": "heosa",
    "classe": "Adjetivo",
    "significado": "Claro / luminoso",
    "etimologia": null
  },
  {
    "termo": "zemüra",
    "classe": "Adjetivo",
    "significado": "Escuro / sombrio",
    "etimologia": null
  },
  {
    "termo": "zümet",
    "classe": "Adjetivo",
    "significado": "Cheio",
    "etimologia": null
  },
  {
    "termo": "neirat",
    "classe": "Adjetivo",
    "significado": "Vazio",
    "etimologia": null
  },
  {
    "termo": "hratik",
    "classe": "Adjetivo",
    "significado": "Limpo",
    "etimologia": null
  },
  {
    "termo": "rüxan",
    "classe": "Adjetivo",
    "significado": "Sujo",
    "etimologia": null
  },
  {
    "termo": "ramik",
    "classe": "Adjetivo",
    "significado": "Seco",
    "etimologia": null
  },
  {
    "termo": "soÿari",
    "classe": "Adjetivo",
    "significado": "Molhado",
    "etimologia": null
  },
  {
    "termo": "däÿom",
    "classe": "Adjetivo",
    "significado": "Enraivecido / com raiva",
    "etimologia": null
  },
  {
    "termo": "omäri",
    "classe": "Adjetivo",
    "significado": "Feliz / contente",
    "etimologia": null
  },
  {
    "termo": "eÿüme",
    "classe": "Adjetivo",
    "significado": "Triste / abatido",
    "etimologia": null
  },
  {
    "termo": "mäon",
    "classe": "Adjetivo",
    "significado": "Saudoso / melancólico pela ausência de algo ou alguém querido",
    "etimologia": null
  },
  {
    "termo": "mäomäri",
    "classe": "Adjetivo",
    "significado": "Nostálgico, feliz pela recordação de algo ou alguém querido.",
    "etimologia": "Formado pela contração de mäon e omäri."
  },
  {
    "termo": "äzumi",
    "classe": "Adjetivo",
    "significado": "Apaixonado(a), em estado de intensa atração afetiva ou romântica por alguém.",
    "etimologia": null
  },
  {
    "termo": "ÿätem",
    "classe": "Adjetivo",
    "significado": "Amedrontado(a), temeroso(a), em estado emocional de medo diante de uma ameaça real ou imaginada.",
    "etimologia": null
  },
  {
    "termo": "zäri",
    "classe": "Advérbio",
    "significado": "Mais",
    "etimologia": null
  },
  {
    "termo": "süne",
    "classe": "Advérbio",
    "significado": "Menos",
    "etimologia": null
  },
  {
    "termo": "ürai",
    "classe": "Advérbio",
    "significado": "Tão/igualmente",
    "etimologia": null
  },
  {
    "termo": "n'äru",
    "classe": "Substantivo",
    "significado": "Diferença, empregado em relações de comparação.",
    "etimologia": null
  },
  {
    "termo": "sä'ru",
    "classe": "Determinante",
    "significado": "Mesmo/mesma",
    "etimologia": null
  },
  {
    "termo": "zorei",
    "classe": "Determinante",
    "significado": "Outro/outra",
    "etimologia": null
  },
  {
    "termo": "üxari",
    "classe": "Determinante",
    "significado": "Qualquer",
    "etimologia": null
  },
  {
    "termo": "züraÿ",
    "classe": "Quantificador",
    "significado": "Muito (singular)",
    "etimologia": null
  },
  {
    "termo": "züraÿon",
    "classe": "Quantificador",
    "significado": "Muitos (plural)",
    "etimologia": null
  },
  {
    "termo": "sutik",
    "classe": "Quantificador",
    "significado": "Pouco (singular)",
    "etimologia": null
  },
  {
    "termo": "sutikon",
    "classe": "Quantificador",
    "significado": "Poucos (plural)",
    "etimologia": null
  },
  {
    "termo": "orüÿ",
    "classe": "Quantificador",
    "significado": "Todo",
    "etimologia": null
  },
  {
    "termo": "orüÿon",
    "classe": "Quantificador",
    "significado": "Todos",
    "etimologia": null
  },
  {
    "termo": "t'üra",
    "classe": "Quantificador",
    "significado": "Algum",
    "etimologia": null
  },
  {
    "termo": "t'üran",
    "classe": "Quantificador",
    "significado": "Alguns",
    "etimologia": null
  },
  {
    "termo": "a'ruk",
    "classe": "Quantificador",
    "significado": "Nenhum",
    "etimologia": null
  },
  {
    "termo": "a'rukon",
    "classe": "Quantificador",
    "significado": "Nenhuma das(dos)",
    "etimologia": null
  },
  {
    "termo": "net",
    "classe": "Advérbio",
    "significado": "Ontem",
    "etimologia": null
  },
  {
    "termo": "toÿ",
    "classe": "Advérbio",
    "significado": "Hoje",
    "etimologia": null
  },
  {
    "termo": "zai",
    "classe": "Advérbio",
    "significado": "Amanhã",
    "etimologia": null
  },
  {
    "termo": "orin",
    "classe": "Advérbio",
    "significado": "Sempre",
    "etimologia": null
  },
  {
    "termo": "eorin",
    "classe": "Advérbio",
    "significado": "Nunca",
    "etimologia": null
  },
  {
    "termo": "a'reÿ",
    "classe": "Advérbio",
    "significado": "Às vezes",
    "etimologia": null
  },
  {
    "termo": "kanü",
    "classe": "Advérbio",
    "significado": "Não mais",
    "etimologia": null
  },
  {
    "termo": "zei",
    "classe": "Advérbio",
    "significado": "Já (já comi)",
    "etimologia": null
  },
  {
    "termo": "ak",
    "classe": "Advérbio",
    "significado": "Acima",
    "etimologia": null
  },
  {
    "termo": "um",
    "classe": "Advérbio",
    "significado": "Abaixo",
    "etimologia": null
  },
  {
    "termo": "ik",
    "classe": "Advérbio",
    "significado": "Direita",
    "etimologia": null
  },
  {
    "termo": "an",
    "classe": "Advérbio",
    "significado": "Esquerda",
    "etimologia": null
  },
  {
    "termo": "ta",
    "classe": "Advérbio",
    "significado": "Frente",
    "etimologia": null
  },
  {
    "termo": "ün",
    "classe": "Advérbio",
    "significado": "Trás",
    "etimologia": null
  },
  {
    "termo": "e",
    "classe": "Partícula",
    "significado": "Não",
    "etimologia": null
  },
  {
    "termo": "t'kün",
    "classe": "Advérbio",
    "significado": "Também",
    "etimologia": null
  },
  {
    "termo": "t'ekün",
    "classe": "Advérbio",
    "significado": "Nem",
    "etimologia": null
  },
  {
    "termo": "mü",
    "classe": "Advérbio",
    "significado": "Bem",
    "etimologia": null
  },
  {
    "termo": "sü",
    "classe": "Advérbio",
    "significado": "Mal",
    "etimologia": null
  },
  {
    "termo": "nüa",
    "classe": "Advérbio",
    "significado": "Talvez",
    "etimologia": null
  },
  {
    "termo": "häo",
    "classe": "Interjeição",
    "significado": "Oi / olá; saudação universal e neutra, independente do horário e do grau de formalidade.",
    "etimologia": null
  },
  {
    "termo": "ramü",
    "classe": "Interjeição",
    "significado": "Saudação cordial associada ao desejo de bem-estar.",
    "etimologia": "Formada por contração histórica de rakün (estar em um estado) e mü (bem)."
  },
  {
    "termo": "tüo",
    "classe": "Interjeição",
    "significado": "Tchau / adeus; despedida universal e neutra.",
    "etimologia": null
  },
  {
    "termo": "müxäri",
    "classe": "Interjeição",
    "significado": "Obrigado / obrigada; interjeição de agradecimento.",
    "etimologia": "Contração histórica de müxat (receber) e omäri (feliz)."
  },
  {
    "termo": "zämisü",
    "classe": "Interjeição",
    "significado": "Desculpa / perdão / sinto muito.",
    "etimologia": "Contração histórica de zämit (sentir) e sü (mal)."
  },
  {
    "termo": "neümi",
    "classe": "Partícula",
    "significado": "Por favor; partícula de cortesia.",
    "etimologia": null
  },
  {
    "termo": "äi",
    "classe": "Partícula",
    "significado": "Sim; partícula de resposta afirmativa.",
    "etimologia": null
  },
  {
    "termo": "xan",
    "classe": "Substantivo",
    "significado": "Dia",
    "etimologia": null
  },
  {
    "termo": "tukan",
    "classe": "Substantivo",
    "significado": "Hora",
    "etimologia": null
  },
  {
    "termo": "suk",
    "classe": "Substantivo",
    "significado": "Minuto",
    "etimologia": null
  },
  {
    "termo": "zuran",
    "classe": "Substantivo",
    "significado": "Mês",
    "etimologia": null
  },
  {
    "termo": "karun",
    "classe": "Substantivo",
    "significado": "Ano",
    "etimologia": null
  },
  {
    "termo": "küÿ",
    "classe": "Numeral",
    "significado": "0",
    "etimologia": null
  },
  {
    "termo": "iÿ",
    "classe": "Numeral",
    "significado": "1",
    "etimologia": null
  },
  {
    "termo": "taÿ",
    "classe": "Numeral",
    "significado": "2",
    "etimologia": null
  },
  {
    "termo": "mäÿ",
    "classe": "Numeral",
    "significado": "3",
    "etimologia": null
  },
  {
    "termo": "zoÿ",
    "classe": "Numeral",
    "significado": "4",
    "etimologia": null
  },
  {
    "termo": "iküÿ",
    "classe": "Numeral",
    "significado": "10₅",
    "etimologia": null
  },
  {
    "termo": "t'küÿ",
    "classe": "Numeral",
    "significado": "20₅",
    "etimologia": null
  },
  {
    "termo": "m'küÿ",
    "classe": "Numeral",
    "significado": "30₅",
    "etimologia": null
  },
  {
    "termo": "z'küÿ",
    "classe": "Numeral",
    "significado": "40₅",
    "etimologia": null
  },
  {
    "termo": "tatakuä",
    "classe": "Substantivo",
    "significado": "Animal de estanho com carapaça de cobre, bípede com 1,5m de altura.",
    "etimologia": null
  },
  {
    "termo": "kumä",
    "classe": "Substantivo",
    "significado": "Animal serpentino grande, semelhante a uma cobra, com cabeça mais arredondada.",
    "etimologia": null
  },
  {
    "termo": "naro",
    "classe": "Substantivo",
    "significado": "Ave genérica",
    "etimologia": null
  },
  {
    "termo": "xahünaro",
    "classe": "Substantivo",
    "significado": "Ave terrestre robusta de cerca de 1,5 m, domesticada principalmente para tração e transporte de cargas. Possui pernas fortes, pescoço curto e plumagem geralmente cinza-escura ou preta.",
    "etimologia": null
  },
  {
    "termo": "kirü",
    "classe": "Substantivo",
    "significado": "Pequeno onívoro urbano, ágil e inteligente, conhecido por invadir casas e depósitos em busca de comida. Usa latrinas específicas e é considerado mais um ladrão inconveniente do que um risco sanitário.",
    "etimologia": null
  },
  {
    "termo": "täruk",
    "classe": "Substantivo",
    "significado": "Ave urbana de pernas muito curtas, que passa a maior parte do tempo voando ou empoleirada e desce ao chão para aproveitar alimentos disponíveis. Oportunista e extremamente comum entre os ygareanos.",
    "etimologia": "Seu nome deriva da vocalização característica “täruk”."
  },
  {
    "termo": "natüÿ",
    "classe": "Substantivo",
    "significado": "Pequeno herbívoro subterrâneo de seis patas, visão reduzida e extrema sensibilidade a vibrações, adaptado à escavação e à vida em galerias. Sua variedade doméstica é criada nos andares subterrâneos da capital como uma importante fonte de carne.",
    "etimologia": null
  },
  {
    "termo": "'rurün",
    "classe": "Substantivo",
    "significado": "Grande herbívoro semiaquático de dorso coberto por placas porosas, onde algas, musgos e pequenos vegetais se fixam naturalmente ao longo da vida. Vive em rios, lagos e áreas alagadas, formando grupos tranquilos e passando longos períodos parcialmente submerso.",
    "etimologia": null
  },
  {
    "termo": "ku'rat mü",
    "classe": "Expressão",
    "significado": "Vá bem; despedida dirigida a quem parte.",
    "etimologia": null
  },
  {
    "termo": "rakün mü",
    "classe": "Expressão",
    "significado": "Fique bem; despedida dirigida a quem permanece.",
    "etimologia": null
  },
  {
    "termo": "ke heinat",
    "classe": "Expressão",
    "significado": "Até logo / até nos vermos novamente.",
    "etimologia": null
  },
  {
    "termo": "toÿek etan",
    "classe": "Expressão",
    "significado": "De nada / não há de quê.",
    "etimologia": null
  },
  {
    "termo": "ük'ÿin mi?",
    "classe": "Expressão",
    "significado": "Com licença; pedido efetivo de permissão.",
    "etimologia": null
  },
  {
    "termo": "ten'aron",
    "classe": "Partícula",
    "significado": "Marcador de distribuição sucessiva por unidades ou grupos, numéricos ou não (ex.: de um em um, de dois em dois, de casa em casa).",
    "etimologia": null
  },
  {
    "termo": "ÿin",
    "classe": "Pronome pessoal",
    "significado": "Eu",
    "etimologia": null
  },
  {
    "termo": "ÿinün",
    "classe": "Pronome pessoal",
    "significado": "Nós",
    "etimologia": null
  },
  {
    "termo": "zän",
    "classe": "Pronome pessoal",
    "significado": "Você",
    "etimologia": null
  },
  {
    "termo": "zänün",
    "classe": "Pronome pessoal",
    "significado": "Vocês/vós",
    "etimologia": null
  },
  {
    "termo": "ka",
    "classe": "Pronome pessoal",
    "significado": "Ela",
    "etimologia": null
  },
  {
    "termo": "kä",
    "classe": "Pronome pessoal",
    "significado": "Ele",
    "etimologia": null
  },
  {
    "termo": "kakün",
    "classe": "Pronome pessoal",
    "significado": "Elas",
    "etimologia": null
  },
  {
    "termo": "käkün",
    "classe": "Pronome pessoal",
    "significado": "Eles",
    "etimologia": null
  },
  {
    "termo": "u",
    "classe": "Artigo",
    "significado": "'a' (classe vocálica, singular)",
    "etimologia": null
  },
  {
    "termo": "ü",
    "classe": "Artigo",
    "significado": "'o' (classe consonantal, singular)",
    "etimologia": null
  },
  {
    "termo": "un",
    "classe": "Artigo",
    "significado": "'as' (classe vocálica, plural)",
    "etimologia": null
  },
  {
    "termo": "ün",
    "classe": "Artigo",
    "significado": "'os' (classe consonantal, plural)",
    "etimologia": null
  },
  {
    "termo": "iÿ",
    "classe": "Artigo",
    "significado": "'um/uma'",
    "etimologia": null
  },
  {
    "termo": "tan",
    "classe": "Verbo",
    "significado": "É (afirmativo)",
    "etimologia": null
  },
  {
    "termo": "etan",
    "classe": "Verbo",
    "significado": "Não é (negativo)",
    "etimologia": null
  },
  {
    "termo": "ti-",
    "classe": "Raiz demonstrativa",
    "significado": "Próximo de quem fala",
    "etimologia": null
  },
  {
    "termo": "ra-",
    "classe": "Raiz demonstrativa",
    "significado": "Próximo de quem ouve",
    "etimologia": null
  },
  {
    "termo": "xu-",
    "classe": "Raiz demonstrativa",
    "significado": "Distante de ambos",
    "etimologia": null
  },
  {
    "termo": "nä-",
    "classe": "Raiz demonstrativa",
    "significado": "Raiz de indeterminação, usada para referentes ou circunstâncias desconhecidos",
    "etimologia": null
  },
  {
    "termo": "titu",
    "classe": "Pronome demonstrativo",
    "significado": "Isto",
    "etimologia": null
  },
  {
    "termo": "ratu",
    "classe": "Pronome demonstrativo",
    "significado": "Isso",
    "etimologia": null
  },
  {
    "termo": "xutu",
    "classe": "Pronome demonstrativo",
    "significado": "Aquilo",
    "etimologia": null
  },
  {
    "termo": "nätu",
    "classe": "Pronome interrogativo",
    "significado": "O quê?",
    "etimologia": null
  },
  {
    "termo": "tine",
    "classe": "Advérbio demonstrativo",
    "significado": "Aqui",
    "etimologia": null
  },
  {
    "termo": "rane",
    "classe": "Advérbio demonstrativo",
    "significado": "Aí",
    "etimologia": null
  },
  {
    "termo": "xune",
    "classe": "Advérbio demonstrativo",
    "significado": "Lá",
    "etimologia": null
  },
  {
    "termo": "näne",
    "classe": "Advérbio interrogativo",
    "significado": "Onde",
    "etimologia": null
  },
  {
    "termo": "ti'ru",
    "classe": "Advérbio demonstrativo",
    "significado": "Para cá",
    "etimologia": null
  },
  {
    "termo": "ra'ru",
    "classe": "Advérbio demonstrativo",
    "significado": "Para aí",
    "etimologia": null
  },
  {
    "termo": "xu'ru",
    "classe": "Advérbio demonstrativo",
    "significado": "Para lá",
    "etimologia": null
  },
  {
    "termo": "nä'ru",
    "classe": "Advérbio interrogativo",
    "significado": "Para onde",
    "etimologia": null
  },
  {
    "termo": "tima",
    "classe": "Advérbio demonstrativo",
    "significado": "Assim / deste modo",
    "etimologia": null
  },
  {
    "termo": "rama",
    "classe": "Advérbio demonstrativo",
    "significado": "Desse modo",
    "etimologia": null
  },
  {
    "termo": "xuma",
    "classe": "Advérbio demonstrativo",
    "significado": "Daquele modo",
    "etimologia": null
  },
  {
    "termo": "näma",
    "classe": "Advérbio interrogativo",
    "significado": "Como / de que maneira",
    "etimologia": null
  },
  {
    "termo": "tiki",
    "classe": "Determinante demonstrativo",
    "significado": "Este/esta",
    "etimologia": null
  },
  {
    "termo": "raki",
    "classe": "Determinante demonstrativo",
    "significado": "Esse/essa",
    "etimologia": null
  },
  {
    "termo": "xuki",
    "classe": "Determinante demonstrativo",
    "significado": "Aquele/aquela",
    "etimologia": null
  },
  {
    "termo": "näki",
    "classe": "Determinante interrogativo",
    "significado": "Qual",
    "etimologia": null
  },
  {
    "termo": "tizet",
    "classe": "Advérbio demonstrativo",
    "significado": "Agora / neste momento",
    "etimologia": null
  },
  {
    "termo": "razet",
    "classe": "Advérbio demonstrativo",
    "significado": "Agora pouco / nesse momento",
    "etimologia": null
  },
  {
    "termo": "xuzet",
    "classe": "Advérbio demonstrativo",
    "significado": "Naquele momento / naquela época",
    "etimologia": null
  },
  {
    "termo": "näzet",
    "classe": "Advérbio interrogativo",
    "significado": "Quando",
    "etimologia": null
  },
  {
    "termo": "ze",
    "classe": "Partícula",
    "significado": "A partir / de (origem. ex: compro carne {ze} você)",
    "etimologia": null
  },
  {
    "termo": "ke",
    "classe": "Partícula",
    "significado": "Até",
    "etimologia": null
  },
  {
    "termo": "ri",
    "classe": "Partícula",
    "significado": "Interioridade(dentro de/em)",
    "etimologia": null
  },
  {
    "termo": "ma",
    "classe": "Partícula",
    "significado": "Exterioridade(fora de)/ limite final / destino / resultado",
    "etimologia": null
  },
  {
    "termo": "sa",
    "classe": "Partícula",
    "significado": "Marcador de posse: sa + possuidor + possuído.",
    "etimologia": null
  },
  {
    "termo": "nuk",
    "classe": "Partícula",
    "significado": "Duração de tempo / por",
    "etimologia": null
  },
  {
    "termo": "kit",
    "classe": "Partícula",
    "significado": "Vez / frequência (uma /kit/ por dia)",
    "etimologia": null
  },
  {
    "termo": "eki",
    "classe": "Partícula",
    "significado": "Por / frequência (uma vez /eki/ dia)",
    "etimologia": null
  },
  {
    "termo": "mei",
    "classe": "Partícula",
    "significado": "(que||referência) para comparações",
    "etimologia": null
  },
  {
    "termo": "ko",
    "classe": "Partícula",
    "significado": "Participante ao qual a relação verbal se dirige / participante relevante da ação. ko também introduz o participante ao qual um estado emocional se dirige. Ex.: rakün'ÿin äzumi ko zän. = Estou apaixonado por você.",
    "etimologia": null
  },
  {
    "termo": "ÿü",
    "classe": "Partícula",
    "significado": "Partícula de introdução de novo sujeito dentro de uma mesma oração/cadeia verbal. A relação semântica entre as ações é determinada pelos verbos e pelo contexto; ÿü não codifica causatividade, permissão, percepção ou qualquer relação específica.",
    "etimologia": null
  },
  {
    "termo": "do",
    "classe": "Partícula",
    "significado": "Partícula nominalizadora anteposta à raiz, separada por espaço. Com adjetivos, representa estados ou qualidades abstratas; com verbos, ações ou processos. Não altera a raiz nem designa automaticamente agentes, instrumentos ou objetos. Ex.: do eÿüme = tristeza; do xahüni = força; do xahü = fortalecimento.",
    "etimologia": null
  },
  {
    "termo": "t'",
    "classe": "Conector",
    "significado": "Partícula de coordenação entre dois blocos de informação.",
    "etimologia": null
  },
  {
    "termo": "k'",
    "classe": "Conector",
    "significado": "Mas / contraponto adversativo",
    "etimologia": null
  },
  {
    "termo": "hü",
    "classe": "Conector",
    "significado": "Porque / introduz um motivo",
    "etimologia": null
  },
  {
    "termo": "ha",
    "classe": "Conector",
    "significado": "Se / introduz uma condição",
    "etimologia": null
  },
  {
    "termo": "zähen",
    "classe": "Conector",
    "significado": "Quando / introduz uma situação temporal",
    "etimologia": null
  },
  {
    "termo": "nuha",
    "classe": "Conector",
    "significado": "Como / da maneira que",
    "etimologia": null
  },
  {
    "termo": "hira",
    "classe": "Conector",
    "significado": "Embora / apesar de",
    "etimologia": null
  },
  {
    "termo": "ÿara",
    "classe": "Conector",
    "significado": "Até mesmo / inclusive",
    "etimologia": null
  },
  {
    "termo": "hi",
    "classe": "Conector",
    "significado": "Que / introduz uma oração de conteúdo",
    "etimologia": null
  },
  {
    "termo": "xeo",
    "classe": "Conector",
    "significado": "Se para perguntas de sim ou não (eu não sei se ela come). xeo ocorre com a partícula mi.",
    "etimologia": null
  },
  {
    "termo": "tüen",
    "classe": "Conector",
    "significado": "Enquanto / durante o período em que",
    "etimologia": null
  },
  {
    "termo": "zäm-",
    "classe": "Marcador verbal",
    "significado": "Futuro",
    "etimologia": null
  },
  {
    "termo": "'räm-",
    "classe": "Marcador verbal",
    "significado": "Passado",
    "etimologia": null
  },
  {
    "termo": "dä",
    "classe": "Marcador verbal",
    "significado": "Adiciona uma condicional ao verbo: recebe[ria]",
    "etimologia": null
  },
  {
    "termo": "zek-",
    "classe": "Marcador verbal",
    "significado": "Anterioridade relativa",
    "etimologia": null
  },
  {
    "termo": "ni",
    "classe": "Marcador verbal",
    "significado": "Aspecto habitual",
    "etimologia": null
  },
  {
    "termo": "ru",
    "classe": "Marcador verbal",
    "significado": "Continuidade (equivalente ao gerúndio)",
    "etimologia": null
  },
  {
    "termo": "tei",
    "classe": "Marcador verbal",
    "significado": "Prefixo imperativo",
    "etimologia": null
  },
  {
    "termo": "näri",
    "classe": "Vocativo",
    "significado": "Querido(a)",
    "etimologia": null
  },
  {
    "termo": "-ni",
    "classe": "Sufixo",
    "significado": "Sufixo de carinho e proximidade para nomes e apelidos, igual para todos os gêneros. Ex.: akiya = akiyani.",
    "etimologia": null
  },
  {
    "termo": "n",
    "classe": "Partícula",
    "significado": "Partícula de plural, anteposta ao substantivo quando não há artigo definido. Pronúncia isolada: murmúrio nasal «hm».",
    "etimologia": null
  },
  {
    "termo": "mi",
    "classe": "Partícula",
    "significado": "Partícula obrigatória no fim da oração interrogativa.",
    "etimologia": null
  },
  {
    "termo": "-asä",
    "classe": "Sufixo",
    "significado": "Procedência após raiz terminada em consoante.",
    "etimologia": null
  },
  {
    "termo": "-sä",
    "classe": "Sufixo",
    "significado": "Procedência após raiz terminada em vogal.",
    "etimologia": null
  },
  {
    "termo": "ÿexünitasä",
    "classe": "Substantivo",
    "significado": "Ygareano; pessoa originária de ÿexünit.",
    "etimologia": "ÿexünit + -asä"
  },
  {
    "termo": "ÿexünitasä",
    "classe": "Adjetivo",
    "significado": "Ygareano; originário de ÿexünit.",
    "etimologia": "ÿexünit + -asä"
  }
]
'@ | ConvertFrom-Json

Write-Host "Total de entradas: $($verbetes.Count)"

if ($Previa) {
    $verbetes | Format-Table termo, classe, significado -Wrap
    return
}

# Confirma que a API responde antes de iniciar a carga.
try {
    $null = Invoke-WebRequest -UseBasicParsing -Uri "${Uri}?Termo=kazui" -Method Get -TimeoutSec 15 -ErrorAction Stop
} catch {
    Write-Error "Não foi possível consultar a API. Verifique se ela está em execução. $($_.Exception.Message)"
    return
}

$cadastrados = 0
$duplicados = 0
$falhas = 0
$processados = 0

foreach ($verbete in $verbetes) {
    $processados++
    Write-Progress -Activity "Importando dicionário ygareano" -Status "$processados de $($verbetes.Count)" -PercentComplete (100 * $processados / $verbetes.Count)
    $body = $verbete | ConvertTo-Json -Depth 5 -Compress
    try {
        $resposta = Invoke-WebRequest -UseBasicParsing `
            -Uri $Uri `
            -Method Post `
            -ContentType "application/json; charset=utf-8" `
            -Body ([System.Text.Encoding]::UTF8.GetBytes($body)) `
            -TimeoutSec 30 `
            -ErrorAction Stop
        if ([int]$resposta.StatusCode -in 200, 201) {
            $cadastrados++
            Write-Host "[OK] $($verbete.termo) - $($verbete.classe)" -ForegroundColor Green
        } else {
            $falhas++
            Write-Warning "Resposta inesperada: HTTP $($resposta.StatusCode) - $($verbete.termo)"
        }
    } catch {
        $http = $_.Exception.Response
        if ($null -ne $http -and [int]$http.StatusCode -eq 409) {
            $duplicados++
            Write-Host "[409] Já cadastrado: $($verbete.termo)" -ForegroundColor Yellow
        } elseif ($null -eq $http) {
            $falhas++
            Write-Warning "Falha de conexão em $($verbete.termo): $($_.Exception.Message). Carga interrompida; execute novamente após corrigir."
            break
        } else {
            $falhas++
            Write-Warning "HTTP $([int]$http.StatusCode) - $($verbete.termo): $($_.Exception.Message)"
        }
    }
}
Write-Progress -Activity "Importando dicionário ygareano" -Completed
Write-Host ""
Write-Host "Cadastrados: $cadastrados | Duplicados: $duplicados | Falhas: $falhas | Não processados: $($verbetes.Count - $processados)"

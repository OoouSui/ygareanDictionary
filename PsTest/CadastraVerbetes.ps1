param(
    [string]$baseUrl = "http://localhost:5226/api/dictionary/words"
)

function Cadastrar-Verbete {
    param(
        [string]$termo,
        [string]$classe,
        [string]$significado,
        [string]$etimologia
    )

    $body = @{
        termo = $termo
        classe = $classe
        significado = $significado
        etimologia = $etimologia
    } | ConvertTo-Json

    Invoke-RestMethod `
        -Uri $baseUrl `
        -Method Post `
        -ContentType "application/json; charset=utf-8" `
        -Body ([System.Text.Encoding]::UTF8.GetBytes($body))
}

$verbetes = @(
    @{
        termo = "ÿexün"
        classe = "Substantivo"
        significado = "Água"
    },
    @{
        termo = "kazui"
        classe = "Substantivo"
        significado = "Casa"
    },
    @{
        termo = "ÿexünit"
        classe = "Substantivo"
        significado = "Mundo"
    }
)

foreach ($verbete in $verbetes) {
    try {
        Cadastrar-Verbete @verbete
    }
    catch {
        Write-Host "Falha ao cadastrar $($verbete.termo): $_" `
            -ForegroundColor Red
    }
}

param(
    [int]$id = 1,
    [string]$termo = "ÿexün",
    [string]$classe = "Substantivo",
    [string]$significado = "Água",
    [string]$etimologia = $null
)

$body = @{
    termo = $termo
    classe = $classe
    significado = $significado
    etimologia = $etimologia
} | ConvertTo-Json

try {
    $response = Invoke-WebRequest `
        -Uri "http://localhost:5226/api/dictionary/words/$id" `
        -Method Put `
        -ContentType "application/json; charset=utf-8" `
        -Body ([System.Text.Encoding]::UTF8.GetBytes($body)) `
        -UseBasicParsing `
        -ErrorAction Stop

    Write-Host "HTTP $($response.StatusCode) - Sucesso!" -ForegroundColor Green
    Write-Host $response.Content
}
catch {
    Write-Host "Falha na atualização: $_" -ForegroundColor Red
}
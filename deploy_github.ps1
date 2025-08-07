Param(
  [string]$RepoName = "nikita-site",
  [ValidateSet("public","private")][string]$Visibility = "public"
)

function Require-Cmd($name){
  if (-not (Get-Command $name -ErrorAction SilentlyContinue)) {
    Write-Error "Требуется $name. Установите и повторите."; exit 1
  }
}

Require-Cmd git
Require-Cmd gh

git init
git add .
git commit -m "Initial commit: сайт Никиты Соленова"
gh repo create $RepoName --source=. --remote=origin --$Visibility --push

Write-Host "Репозиторий создан и загружен. Вкладка Actions запустит автодеплой в GitHub Pages." -ForegroundColor Green
gh repo view $RepoName --web

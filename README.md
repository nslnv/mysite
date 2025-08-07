
---
## Мгновенное развертывание на GitHub Pages (через gh)

Требуется установленный **git** и **GitHub CLI** (выполните `gh auth login`).

Linux/macOS:
```bash
cd nikita-site
./deploy_github.sh nikita-site public
```

Windows (PowerShell):
```powershell
Set-ExecutionPolicy -Scope Process Bypass
cd nikita-site
./deploy_github.ps1 -RepoName "nikita-site" -Visibility public
```

После пуша откройте вкладку **Actions** — workflow сам задеплоит сайт. Итоговый URL появится в job «Deploy to GitHub Pages».

### Кастомный домен
В настройках Pages укажите домен и добавьте у регистратора CNAME на `username.github.io`. При желании создайте файл `CNAME` в корне проекта с именем домена.

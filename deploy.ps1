# Builds the admin panel, adds the public legal pages, and deploys to Firebase Hosting.
# Run from D:\zunoai_admin:   .\deploy.ps1
$ErrorActionPreference = "Stop"

flutter build web
if ($LASTEXITCODE -ne 0) { throw "flutter build web failed" }

# Flutter does not always copy these into build\web, so copy them explicitly.
Copy-Item web\privacy.html build\web\privacy.html -Force
Copy-Item web\delete-account.html build\web\delete-account.html -Force

firebase deploy --only hosting

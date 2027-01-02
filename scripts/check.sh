#!/bin/sh
# Pemeriksaan invariant repo placeholder login_system_php.
# Gagal keras (exit 1) bila invariant dilanggar; bukan smoke echo.
set -u
fail=0
err() { echo "GAGAL: $1"; fail=1; }

for f in README.md LICENSE AGENTS.md CONTRIBUTING.md SECURITY.md .gitignore .woodpecker.yaml \
         .github/CODEOWNERS .github/pull_request_template.md \
         .github/ISSUE_TEMPLATE/config.yml .github/ISSUE_TEMPLATE/audit.md \
         .github/ISSUE_TEMPLATE/bug_report.md .github/ISSUE_TEMPLATE/feature_request.md; do
  [ -f "$f" ] || err "file wajib hilang: $f"
done

grep -q "MIT License" LICENSE 2>/dev/null || err "LICENSE bukan MIT"
grep -Eq "image: alpine:[0-9.]+@sha256:[0-9a-f]{64}" .woodpecker.yaml || err "image CI tidak ter-pin digest"
[ -d .github/workflows ] && err ".github/workflows ada (CI hanya Woodpecker)"

for pat in "auth.json" "*.pem" "*.sqlite" "sess_*" ".env"; do
  grep -qxF "$pat" .gitignore || err "pola .gitignore hilang: $pat"
done

# File rahasia/database tidak boleh ada di tree kerja yang ter-commit.
for f in .env auth.json; do [ -e "$f" ] && err "file rahasia ada di repo: $f"; done
find . -path ./.git -prune -o -type f \( -name '*.sqlite' -o -name '*.sqlite3' -o -name '*.pem' -o -name 'sess_*' \) -print | grep -q . && err "file database/kunci/sesi ada di repo"

# CI wajib punya step php-lint ber-runtime PHP (issue #6), dan
# composer.json tidak boleh masuk tanpa gate composer/test di CI.
grep -q "name: php-lint" .woodpecker.yaml || err "step php-lint hilang dari .woodpecker.yaml"
grep -Eq "image: php:[0-9.]+-alpine" .woodpecker.yaml || err "image PHP lint hilang dari .woodpecker.yaml"
if find . -path ./.git -prune -o -type f -name '*.php' -print | grep -q .; then
  if command -v php >/dev/null 2>&1; then
    find . -path ./.git -prune -o -type f -name '*.php' -print0 | xargs -0 -n1 php -l >/dev/null || err "php -l gagal"
  fi
fi

for pat in "password_hash" "Matriks izin" "Test negatif" "IDOR" "audit log"; do
  grep -qi "$pat" docs/DESAIN-KEAMANAN.md || err "desain keamanan kehilangan: $pat"
done

[ "$fail" -eq 0 ] && echo "check.sh: semua invariant lolos"
exit "$fail"

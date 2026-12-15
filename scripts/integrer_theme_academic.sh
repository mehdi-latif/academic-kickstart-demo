#!/bin/bash
# =====================================================================
# Intègre le thème Academic modifié (sous-module themes/academic) dans
# le dépôt du site, sous forme de fichiers normaux.
#
# À lancer UNE SEULE FOIS, sur le Mac (seule machine qui possède le
# thème modifié), depuis n'importe quel dossier du projet :
#
#     bash scripts/integrer_theme_academic.sh
#
# Sécurités :
#   - s'arrête à la moindre anomalie ;
#   - compile le site AVANT et APRÈS, et compare les deux résultats ;
#   - copie complète du projet + historique du thème avant toute modification ;
#   - ne commite et ne pousse qu'après confirmation explicite (o/N).
# Voir PROCEDURE_THEME_MAC.md pour le détail et le retour arrière.
# =====================================================================
set -euo pipefail

THEME="themes/academic"
HUGO_ATTENDU="v0.101.0"

etape() { printf '\n==== %s\n' "$*"; }
ok()    { printf '  OK : %s\n' "$*"; }
arret() { printf '\nARRÊT : %s\n' "$*" >&2; exit 1; }
confirmer() {
  local rep
  read -r -p "  $1 [o/N] " rep
  [ "$rep" = "o" ] || [ "$rep" = "O" ]
}

cd "$(git rev-parse --show-toplevel)" || arret "pas dans un dépôt Git"
SITE="$(pwd)"
DATE="$(date +%Y%m%d-%H%M%S)"
BACKUP="${SITE}_backup_${DATE}"
BUNDLE="${HOME}/academic_theme_history_${DATE}.bundle"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/integration_theme.XXXXXX")"

instructions_retour() {
  cat >&2 <<EOF

  Rien n'a été commité. Pour revenir exactement à l'état de départ :

      cd "$(dirname "$SITE")"
      mv "$SITE" "${SITE}_echec_${DATE}"
      mv "$BACKUP" "$SITE"

EOF
}

# ---------------------------------------------------------------------
etape "1/7  Vérifications de départ"
# ---------------------------------------------------------------------
echo "  Projet : $SITE"

command -v hugo >/dev/null || arret "hugo introuvable"
HV="$(hugo version)"
case "$HV" in
  *"${HUGO_ATTENDU}"*extended*) ok "${HV:0:60}" ;;
  *) arret "Hugo ${HUGO_ATTENDU} extended attendu, trouvé : $HV" ;;
esac

[ "$(git rev-parse --abbrev-ref HEAD)" = "master" ] \
  || arret "placez-vous sur master (git switch master)"
# (l'état interne du thème est vérifié plus bas, séparément)
[ -z "$(git status --porcelain --untracked-files=no --ignore-submodules=all)" ] \
  || { git status --short --untracked-files=no --ignore-submodules=all; arret "le dépôt contient des modifications non commitées"; }
ok "branche master, dépôt propre"

git pull --ff-only || arret "git pull a échoué"
ok "à jour avec origin"

[ "$(git ls-files -s "$THEME" | awk '{print $1}' | sort -u)" = "160000" ] \
  || arret "$THEME n'est pas un sous-module (procédure déjà faite ?)"
[ -e "$THEME/.git" ] || arret "$THEME/.git absent : le thème n'est pas présent sur cette machine"
[ -d "$THEME/layouts" ] \
  || arret "$THEME ne ressemble pas au thème Academic"
ok "$THEME est un sous-module, commit $(git -C "$THEME" rev-parse --short HEAD)"

case "$(git submodule status "$THEME")" in
  +*) echo "  Attention : le commit actuel du thème diffère de celui enregistré dans le site."
      echo "  C'est la version actuellement sur le disque (celle que Hugo utilise) qui sera intégrée."
      confirmer "Continuer ?" || arret "annulé par l'utilisateur" ;;
esac

etat_theme="$(git -C "$THEME" status --porcelain | grep -v '\.DS_Store$' || true)"
if [ -n "$etat_theme" ]; then
  echo "  Le thème contient des modifications non commitées :"
  echo "$etat_theme" | sed 's/^/    /'
  echo "  Elles seront intégrées telles quelles (c'est ce que Hugo utilise aujourd'hui)."
  confirmer "Continuer ?" || arret "annulé par l'utilisateur"
else
  ok "aucune modification non commitée dans le thème"
fi

# ---------------------------------------------------------------------
etape "2/7  Compilation de référence (AVANT)"
# ---------------------------------------------------------------------
hugo --minify -d "$TMP/avant" >"$TMP/avant.log" 2>&1 \
  || { tail -20 "$TMP/avant.log"; arret "le site ne compile pas AVANT la procédure : rien n'a été modifié"; }
ok "compilation réussie ($(find "$TMP/avant" -type f | wc -l | tr -d ' ') fichiers)"
# Hugo peut toucher des fichiers suivis (ex. .hugo_build.lock) : on vérifie
[ -z "$(git status --porcelain --untracked-files=no --ignore-submodules=all)" ] || { git status --short; arret "la compilation a modifié des fichiers suivis"; }

# ---------------------------------------------------------------------
etape "3/7  Sauvegardes"
# ---------------------------------------------------------------------
cp -Rp "$SITE" "$BACKUP" || arret "copie de sauvegarde impossible"
ok "copie complète : $BACKUP"
git -C "$THEME" bundle create "$BUNDLE" --all >/dev/null 2>&1 \
  || arret "création du bundle impossible"
git -C "$THEME" bundle verify "$BUNDLE" >/dev/null 2>&1 \
  || arret "bundle invalide"
ok "historique du thème : $BUNDLE"

# À partir d'ici, toute erreur affiche la marche à suivre pour revenir en arrière
trap 'instructions_retour' ERR

# ---------------------------------------------------------------------
etape "4/7  Conversion du sous-module en dossier normal"
# ---------------------------------------------------------------------
find "$THEME" -name .DS_Store -delete
git rm --cached -q "$THEME"
git config -f .gitmodules --remove-section "submodule.$THEME" 2>/dev/null || true
git config --remove-section "submodule.$THEME" 2>/dev/null || true
rm -rf "${THEME:?}/.git"
if grep -q "$THEME" .gitmodules; then instructions_retour; arret ".gitmodules mentionne encore $THEME"; fi
ok "sous-module retiré, fichiers conservés"

git add -f "$THEME" .gitmodules

nb_disque=$(find "$THEME" -type f | wc -l | tr -d ' ')
nb_git=$(git ls-files "$THEME" | wc -l | tr -d ' ')
[ "$nb_disque" = "$nb_git" ] \
  || { instructions_retour; arret "fichiers sur disque ($nb_disque) ≠ fichiers suivis ($nb_git)"; }
modes="$(git ls-files -s "$THEME" | awk '{print $1}' | sort -u)"
case "$modes" in
  *160000*) instructions_retour; arret "un sous-module subsiste dans $THEME" ;;
esac
ok "$nb_git fichiers du thème ajoutés"

parasites=$(git ls-files "$THEME" | grep -E '(^|/)(resources|node_modules|public)/' || true)
if [ -n "$parasites" ]; then
  echo "$parasites" | head -20 | sed 's/^/    /'
  confirmer "Ces fichiers semblent parasites. Continuer quand même ?" \
    || { instructions_retour; arret "annulé par l'utilisateur"; }
fi

# ---------------------------------------------------------------------
etape "5/7  Compilation de contrôle (APRÈS) et comparaison"
# ---------------------------------------------------------------------
hugo --minify -d "$TMP/apres" >"$TMP/apres.log" 2>&1 \
  || { tail -20 "$TMP/apres.log"; instructions_retour; arret "le site ne compile plus APRÈS la conversion"; }
ok "compilation réussie"

if diff -rq "$TMP/avant" "$TMP/apres" >"$TMP/diff.txt" 2>&1; then
  ok "site généré IDENTIQUE avant/après"
else
  cat "$TMP/diff.txt" | head -30 | sed 's/^/    /'
  if grep -vqE 'sitemap\.xml|index\.xml' "$TMP/diff.txt"; then
    instructions_retour
    arret "le site généré diffère"
  fi
  echo "  Seuls des sitemap.xml / index.xml diffèrent (dates) : sans conséquence."
fi

# ---------------------------------------------------------------------
etape "6/7  Commit"
# ---------------------------------------------------------------------
git status --short | grep -v "^A  $THEME/" | sed 's/^/    /' || true
echo "    + $nb_git fichiers ajoutés dans $THEME/"
confirmer "Créer le commit ?" || { instructions_retour; arret "annulé avant le commit"; }
git commit -q -m "Intégration du thème Academic modifié (remplace le sous-module)"
ok "commit $(git rev-parse --short HEAD)"

trap - ERR

# ---------------------------------------------------------------------
etape "7/7  Push"
# ---------------------------------------------------------------------
if confirmer "Pousser sur origin/master maintenant ?"; then
  git push origin master
  ok "poussé"
else
  echo "  Non poussé. Pour pousser plus tard : git push origin master"
  echo "  Pour annuler le commit (rien n'est perdu, fichiers conservés) : git reset --soft HEAD~1"
fi

cat <<EOF

Terminé. À conserver quelques semaines, puis à supprimer :
  - copie du projet      : $BACKUP
  - historique du thème  : $BUNDLE
  - ancienne copie interne du sous-module : $SITE/.git/modules/$THEME
EOF
rm -rf "$TMP"

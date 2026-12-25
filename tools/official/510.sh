# #510 Org: Org mode in GNU Emacs (GPL-3.0-or-later), the program the format belongs to
. "$(dirname "$0")/lib.sh"
emacs --version | sed -n 1p
heads() { emacs --batch -l org "$1" --eval '(progn (princ (format "Org %s\n" (org-version))) (org-element-map (org-element-parse-buffer) (quote headline) (lambda (h) (princ (format "headline of level %d: %s\n" (org-element-property :level h) (org-element-property :raw-value h))))))'; }
sample hello.org
heads "$D/hello.org" | tee out.txt
same "$(sed 1d out.txt)" 'headline of level 1: Hello, World!'
echo 'text export:'; emacs --batch "$D/hello.org" -l ox-ascii --eval '(princ (org-export-as (quote ascii) nil nil t))'; echo
echo 'every text is valid Org, so the control is a copy without the star:'
sed 's/^\* //' "$D/hello.org" > bad.org; heads "$W/bad.org" | tee c.txt; same "$(sed 1d c.txt)" ''

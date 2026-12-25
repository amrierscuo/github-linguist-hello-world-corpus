# #815 edn: Clojure's own clojure.edn reader (EPL-1.0)
. "$(dirname "$0")/lib.sh"
M=https://repo1.maven.org/maven2/org/clojure; CP=
for j in clojure/1.12.0/clojure-1.12.0 spec.alpha/0.5.238/spec.alpha-0.5.238 core.specs.alpha/0.4.74/core.specs.alpha-0.4.74; do curl -fsSLO "$M/$j.jar"; CP="$CP${CP:+:}$W/${j##*/}.jar"; done
read_edn() { F="$1" java -cp "$CP" clojure.main -e '(require (quote clojure.edn)) (let [m (clojure.edn/read-string (slurp (System/getenv "F")))] (println "Clojure" (clojure-version)) (prn m) (println (:greeting m)))'; }
sample hello.edn
read_edn "$D/hello.edn" | tee out.txt
same "$(tail -1 out.txt)" 'Hello, World!'
tr -d '}' < "$D/hello.edn" > bad.edn; refused read_edn "$W/bad.edn"

# #149 Cypher: Neo4j Community Edition (GPL-3.0), the database Cypher was made for, from Neo4j's official container image
. "$(dirname "$0")/lib.sh"
I=neo4j:5.26-community; docker pull -q "$I"; docker image inspect --format '{{index .RepoDigests 0}}' "$I"
docker run -d --name corpus-neo4j -e NEO4J_AUTH=none "$I" >/dev/null; trap 'docker rm -f corpus-neo4j >/dev/null' EXIT
q() { docker exec -i corpus-neo4j cypher-shell --format plain < "$1"; }
echo 'RETURN 1;' > one.cypher
for _ in $(seq 60); do q one.cypher >/dev/null 2>&1 && break; sleep 2; done
docker exec corpus-neo4j neo4j --version; docker exec corpus-neo4j cypher-shell --version
sample hello.cypher
q "$D/hello.cypher" | tee out.txt
same "$(cat out.txt)" "$(printf 'greeting\n"Hello, World!"')"
sed "s/'World!' //" "$D/hello.cypher" > bad.cypher; cat bad.cypher; refused q bad.cypher

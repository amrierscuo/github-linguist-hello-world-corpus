# #189 Eiffel: EiffelStudio by Eiffel Software, the company of the language's author (GPL-2.0 edition), from its container image
. "$(dirname "$0")/lib.sh"
I=eiffel/eiffel:26.09; docker pull -q "$I"; docker image inspect --format '{{index .RepoDigests 0}}' "$I"
cat > hello.ecf <<'E'
<?xml version="1.0" encoding="ISO-8859-1"?>
<system xmlns="http://www.eiffel.com/developers/xml/configuration-1-20-0" name="hello" uuid="6E2A7D0C-3E52-4B0C-9E5C-0D7C6C5B7F11">
  <target name="hello">
    <root class="HELLO_WORLD" feature="make"/>
    <setting name="console_application" value="true"/>
    <library name="base" location="$ISE_LIBRARY/library/base/base.ecf"/>
    <cluster name="root" location="."/>
  </target>
</system>
E
sample hello_world.e
docker run --rm -v "$D/hello_world.e:/in/hello_world.e:ro" -v "$W/hello.ecf:/in/hello.ecf:ro" "$I" bash -c '
  mkdir -p /tmp/a /tmp/b && cp /in/* /tmp/a/ && cp /in/* /tmp/b/ && cd /tmp/a && ec -version
  ec -batch -clean -finalize -c_compile -config hello.ecf -target hello > build.txt 2>&1; code=$?; tail -5 build.txt; echo "ec exit code $code"; [ $code = 0 ] || exit 1
  echo ----; ./EIFGENs/hello/F_code/hello; echo ----
  cd /tmp/b && sed "s/%N\")/%N)/" hello_world.e > x && cat x > hello_world.e
  ec -batch -clean -finalize -c_compile -config hello.ecf -target hello > build.txt 2>&1 || true; grep -m3 -iE "error|syntax" build.txt || true
  if [ -e EIFGENs/hello/F_code/hello ]; then echo "CONTROL ACCEPTED"; exit 1; else echo "PASS: broken copy refused, no program was built"; fi' | tee out.txt
same "$(awk '/^----$/{n++; next} n==1' out.txt)" 'Hello, World!'

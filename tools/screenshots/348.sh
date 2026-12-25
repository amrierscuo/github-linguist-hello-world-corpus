#!/usr/bin/env bash
# #348 Jupyter Notebook: Jupyter Notebook 7.7.0 with ipykernel 7.1.0 and nbformat 5.10.4 (the last two as in the recorded test)
# Terms of the picture: This project's notebook, run in Jupyter Notebook 7.7.0, BSD 3-Clause License. Jupyter is a registered trademark of LF Charities.
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#348 Jupyter Notebook"
mkdir "$W/dl" "$W/work"
get() { curl -fsSL --retry 3 --max-time 120 -o "$W/dl/$3" "https://files.pythonhosted.org/packages/$2/$3"; echo "$1  $W/dl/$3" | sha256sum -c -; }
get 57101923d0a2e5ab437b8debfecc4c9b5226e3b1b876c0fe7a35fc140e0043ef 59/c0/636a0f46f50277e10042f0e20a73c6e05123ffd0782ac256b5d1a5fa7739 notebook-7.7.0-py3-none-any.whl
get 763b5ec6c5b7776f6a8d7ce09b267693b4e5ce75cb50ae696aaefb3c85e1ea4c a3/17/20c2552266728ceba271967b87919664ecc0e33efca29c3efc6baf88c5f9 ipykernel-7.1.0-py3-none-any.whl
python3 -m venv "$W/venv"
timeout 300 "$W/venv/bin/pip" install -q --disable-pip-version-check "$W"/dl/*.whl nbformat==5.10.4
# the server works on a copy, so the sample file stays untouched
cp "$S/hello.ipynb" "$W/work/"
cd "$W/work"
# Local address only, on a machine that is deleted after the job: documented setting for no token, so no token exists or can be shown.
"$W/venv/bin/jupyter" notebook --no-browser --expose-app-in-browser --ServerApp.ip=127.0.0.1 --ServerApp.port=8348 --ServerApp.port_retries=0 --IdentityProvider.token='' --ServerApp.root_dir="$W/work" > "$W/server.log" 2>&1 &
SRV=$!; trap 'kill "$SRV" 2>/dev/null || true' EXIT
for i in $(seq 60); do curl -fsS -o /dev/null http://127.0.0.1:8348/api 2>/dev/null && break; sleep 1; done
curl -fsS -o /dev/null http://127.0.0.1:8348/api
# the same as the menu entry Run > Run All Cells
export SHOT_JS='(async () => {
  const z = ms => new Promise(r => setTimeout(r, ms));
  const until = async (f, w) => { for (let i = 0; i < 60; i++) { if (f()) return; await z(500); } throw new Error("not ready: " + w); };
  await until(() => window.jupyterapp && document.querySelector(".jp-NotebookPanel .jp-CodeCell"), "notebook");
  await jupyterapp.restored;
  await z(1500);
  await jupyterapp.commands.execute("notebook:run-all-cells");
  await until(() => [...document.querySelectorAll(".jp-NotebookPanel .jp-OutputArea-output")].some(e => e.textContent.includes("Hello, World!")), "output");
  await z(1000);
  return true;
})()'
node "$SHOT" http://127.0.0.1:8348/notebooks/hello.ipynb "$OUT/348.png" 720 388 2 0 "#menu-panel" ".jp-NotebookPanel"
{ echo "notebook $("$W/venv/bin/jupyter" notebook --version)"
  "$W/venv/bin/python" -c 'import ipykernel, nbformat, jupyterlab; print("ipykernel", ipykernel.__version__, "nbformat", nbformat.__version__, "jupyterlab", jupyterlab.__version__)'
  ( cd "$S" && sha256sum hello.ipynb ); ( cd "$W/dl" && sha256sum *.whl ); } > "$OUT/348.txt"
identify "$OUT/348.png"

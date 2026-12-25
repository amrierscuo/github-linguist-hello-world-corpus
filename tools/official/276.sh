# #276 HCL: hcldec from HashiCorp's own HCL library (MPL-2.0)
. "$(dirname "$0")/lib.sh"
export GOPATH="$W/go" GOFLAGS=-modcacherw; go install github.com/hashicorp/hcl/v2/cmd/hcldec@latest
go version -m "$GOPATH/bin/hcldec" | sed -n 1,3p
sample hello.hcl
printf 'object {\n  attr "message" {\n    type     = string\n    required = true\n  }\n}\n' > spec.hcldec
"$GOPATH/bin/hcldec" --spec=spec.hcldec "$D/hello.hcl" | tee out.json
same "$(jq -r .message out.json)" 'Hello, World!'
sed 's/"$//' "$D/hello.hcl" > bad.hcl; refused "$GOPATH/bin/hcldec" --spec=spec.hcldec bad.hcl

# #811 crontab: the cron daemon of Ubuntu (Vixie cron, under Paul Vixie's own free license) in a container whose clock starts ten seconds before 09:00
. "$(dirname "$0")/lib.sh"
sample crontab
docker run --rm -v "$D/crontab:/sample:ro" ubuntu:24.04 bash -c '
  set -e; export DEBIAN_FRONTEND=noninteractive
  apt-get update -qq; apt-get install -y -qq cron faketime >/dev/null 2>&1; dpkg-query -W cron
  sed -i "/pam_loginuid/d" /etc/pam.d/cron
  printf "#!/bin/sh\ncat > /tmp/part; mv /tmp/part /tmp/mail\n" > /usr/sbin/sendmail; chmod 755 /usr/sbin/sendmail
  crontab /sample; echo "installed crontab:"; crontab -l
  sed "s/^0 9/0 99/" /sample > /tmp/bad; if crontab -u nobody /tmp/bad; then echo "CONTROL ACCEPTED"; exit 1; else echo "PASS: broken copy refused"; fi
  faketime "2026-01-05 08:59:50" cron -f & c=$!
  for i in $(seq 90); do [ -s /tmp/mail ] && break; sleep 1; done; kill $c || true
  echo "mail sent by cron for the 09:00 job:"; cat /tmp/mail
  grep -qx "Hello, World!" /tmp/mail; echo "PASS: cron ran the command at 09:00"'

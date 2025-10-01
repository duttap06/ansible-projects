export GITLAB_TOKEN=glpat-WQ-xduZ-_svUfYYzTAsN

flux bootstrap gitlab --hostname=https://gitlab.consulting.redhat.com --owner=pdutta --repository=morgan-stanley --branch=main --token=sha256~SHJLbRF6HxpXB9RZ5-QQn5qXtRogV_EFChzFrA5GMyE --ssh-hostname=gitlab.consulting.redhat.com:2222 --path=clusters/ms-cluster --interval=30s --private-key-file=/home/pdutta/.ssh/id_rsa --token-auth --timeout 10m

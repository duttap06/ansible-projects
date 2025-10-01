# Non-isolated environment
On the control node, make sure python kubernetes module is installed:
```
sudo pip3 install kubernetes
```

Install the required ansible collections (assuming the current working directory is `rhacs-automation/ansible`):
```
ansible-galaxy collection install -r collections/requirements.yaml
```

**Notes**:
* The above install the collections from Red Hat ansible automation hub.
* Change the URLs in `requirements.yaml` to point to private ansible automation hub in a disconnected environment.
* The execution environments for Ansible Automation Platform or Ansible Tower should  already has python kubernetes module and ansible-galaxy collections (kubernetes.core and cloud.common) installed, no further action is required.

# Isolated environment
For environment without ansible automation hub, download the collections tarballs and untar them into the following folders under this folder (assuming the current working directory is `rhacs-automation/ansible`):
```
ansible_collections
├── cloud
│   └── common
└── kubernetes
    └── core
```

# Storing files for ansible collections in git repo (optional)
The following shows how to setup the requires collections into git repo:
```
git clone ssh://git@gitlab.consulting.redhat.com:2222/bkhoo/morgan-stanley.git

k8s_core=kubernetes-core-2.4.0.tar.gz
cloud_common=cloud-common-2.1.4.tar.gz

curl -sL https://galaxy.ansible.com/download/${k8s_core} -o /tmp/${k8s_core}
curl -sL https://galaxy.ansible.com/download/${cloud_common} -o /tmp/${cloud_common}

mkdir -p morgan-stanley/rhacs-automation/ansible/collections/ansible_collections/cloud/common
mkdir -p morgan-stanley/rhacs-automation/ansible/collections/ansible_collections/kubernetes/core

tar -xf /tmp/${k8s_core} -C morgan-stanley/rhacs-automation/ansible/collections/ansible_collections/kubernetes/core
tar -xf /tmp/${cloud_common} -C morgan-stanley/rhacs-automation/ansible/collections/ansible_collections/cloud/common/

rm -f /tmp/${k8s_core}
rm -f /tmp/${cloud_common}

git add --all
git push

unset k8s_core cloud_common
```

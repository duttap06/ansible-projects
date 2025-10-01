# Deploy RHACM, GitOps to OCP using Ansible Automation Platform

This repository houses assets for deploying Red Hat Advanced Cluster Management (RHACM) and Red Hat GitOps operators along with sample ArgoCD applications synchronized to work with Red Hat GitOps.
This process is conducted via Red Hat Advanced Cluster Management (RHACM) as a function of GitOps where clusters and their states and supporting automation are defined in a Git repository for end-to-end provisioning of OpenShift clusters, their governance, policies, and applications.
A Red Hat OpenShift cluster is set up as the Hub cluster while one or more OpenShift or Kubernetes clusters serve as the spoke or managed clusters on which RHACM deploys applications in conjunction with ArgoCD. Here is an overview of a typical Red Hat Advanced Cluster Management architecture.

![Red Hat Advanced Cluster Management Overview](assets/RHACM-GitOps.png)

## Procedures & Documentation
There is a Hub Cluster (known as Prime) on which Red Hat GitOps, RHACM operators and all the other required supporting resources are deployed using Ansible Playbooks running on an AAP2.0 platform.
Configuration of ArgoCD follows, which then allows for pushing of GitOps driven applications to  Spoke Clusters using RHACM.

## Featured Technologies:
- [Red Hat OpenShift Container Platform](https://cloud.redhat.com/products/container-platform)
- [Red Hat Advanced Cluster Management](https://www.redhat.com/en/technologies/management/advanced-cluster-management)
- [Red Hat Ansible Automation Platform 2.x](https://www.redhat.com/en/technologies/management/ansible)
- [Red Hat GitOps (ArgoCD)](https://cloud.redhat.com/blog/announcing-openshift-gitops)

## Prerequisites

- An OpenShift 4.13.10+ cluster (to act as RHACM Hub)
- One or more OpenShift or Kubernetes spoke clusters
- Red Hat Registry Pull Secret (or an offline mirror registry pull secret)
- SSH Key pair
- A RH Ansible Automation Platform subscription packaged as a Satellite-compatible zip'd manifest file

## Running Locally

- Install Ansible on a local host
- Install needed pip modules: `pip3 install -r ./requirements.txt`
- Install needed Ansible Collections: `ansible-galaxy collection install -r ./collections/requirements.yml`
- Log into Hub OpenShift with `oc login`

## Quickstart

- There are three processes that are needed to deploy RHACM & GitOps using Ansible/AAP2:
- One-time setup of a Hub Cluster with required modules for ansible
- Updating the ms-vars.yaml file with data relevant for running the playbooks
- Invoking deploy.yaml from ansible-playbook/AAP2 to deploy all components on the Hub cluster and ArgoCD applications on the Spoke Clusters

## OpenShift Hub Cluster Setup

### Setup the Hub Cluster - Deploy Operators & Workloads

The following Playbook will take a fresh OpenShift 4.9+ cluster and deploy:

- Red Hat Advanced Cluster Management
- Red Hat GitOps (ArgoCD)


```bash
ansible-playbook deploy.yaml \
  -e deploy_rhacm=true \
  -e deploy_rh_gitops=true \
  --extra-vars @./ms-vars.yaml -vvv
```
### Directory Structure

- ./ansible - All the Ansible Automation related files are stored here and in subdirectories such as roles and templates
- ./ansible/collections - Contains a requirements.yaml to be used with pip install before running the playbooks
- ./ansible/roles - Contains tasks and templates for deploying RHACM & GitOps operators and various components to enable ArgoCD work with GitOps and RHACM
- ./requirements.txt - Additional components for pip install (in addition to collections, if required)
- ./ms-vars.yaml - Data file required for running ansible playbooks
- ./deploy.yaml - Driver YAML file to be invoked from ansible playbook or AAP2

### Docs & Examples
- Ansible Automation Platform 2.0 on OpenShift Setup
- ArgoCD Setup

### Helpful Links
TBD

### TO-DO/WishList
- Set up playbooks to run on AAP2 platform
- Restructure ms-vars.yaml file to minimize data entry

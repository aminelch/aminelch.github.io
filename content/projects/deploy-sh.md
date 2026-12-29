---
title: Deploy.sh
icon: rocket
slug: 'deploy-sh'
draft: false
date: 2024-12-22
tags:
  - docker
  - deployer
  - devcontainers
  - automatisation
  - shell
  - cli-tools
  - provisionning
  - infrastructure

url: '/projects/deploy-sh'

description: >
    Le projet deploy.sh a été conçu pour automatiser la création d'environnements de développement légers basés sur
    Docker, permettant ainsi de configurer des environnements de manière rapide et à la volée.
---

## Cadre Technique

| Catégorie | Technologies utilisées |
| :--- | :--- |
| **Langage / Script** | Bash (CLI `deploy.sh`) |
| **Conteneurisation** | [Docker](https://www.docker.com/) |
| **Image de base** | [Debian systemd](https://gitlab.com/cool-devops-stuff/debian-systemd) (image personnalisée) |
| **Hébergement** | [GitLab](https://gitlab.com/cool-devops-stuff/deploy.sh) |

## Contexte du Projet

Lors du développement et du test de rôles Ansible ou de configurations système, il est souvent nécessaire de disposer rapidement de machines Linux isolées avec `systemd` actif, sans la lourdeur de machines virtuelles complètes.

## Problématique

Monter manuellement des conteneurs ou des VMs pour chaque test ralentit le cycle de développement, génère des écarts de configuration entre les environnements et complique le nettoyage après test.

## Solution Apportée

Le projet [deploy.sh](https://gitlab.com/cool-devops-stuff/deploy.sh) automatise la création et la gestion d'environnements légers basés sur [Docker](https://www.docker.com/) à partir de l'image personnalisée [Debian systemd](https://gitlab.com/cool-devops-stuff/debian-systemd), permettant de provisionner et détruire des environnements reproductibles à la volée.

![Démo de deploy.sh](https://gitlab.com/cool-devops-stuff/deploy.sh/-/raw/main/deploy-container.gif)

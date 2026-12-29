---
title: Starter Kit
icon: starter-kit
slug: 'starter-kit'
date: 2023-01-04
tags: [bash, automatisation, scripting, git, ssh, zsh, shell]
url: '/projects/starter-kit'

description: >
  StarterKit est un script Bash, conçu pour automatiser la mise en place d’une workstation vide en quelques minutes
---

## Cadre Technique

| Catégorie | Technologies utilisées |
| :--- | :--- |
| **Langage / Script** | [Bash](https://en.wikipedia.org/wiki/Bash_(Unix_shell)) (standard POSIX) |
| **Shell & Plugins** | [Zsh](https://www.zsh.org/), [Oh My Zsh](https://ohmyz.sh/) |
| **Outils provisionnés** | Docker, Git, SSH |
| **Sécurité locale** | Certificats SSL/TLS (Firefox & Chrome), permissions SSH |

## Contexte du Projet

**StarterKit** est un script Bash développé au début de ma carrière de développeur backend pour automatiser l'initialisation complète d'un poste de travail Linux vierge en quelques minutes.

## Problématique

Configurer manuellement chaque nouvelle machine (paquets, clés SSH, configuration Git, shell Zsh, certificats locaux) est chronophage, répétitif et source d'oublis ou d'incohérences entre postes.

## Solution Apportée

Un script unique conforme aux standards [POSIX](https://www.techtarget.com/whatis/definition/POSIX-Portable-Operating-System-Interface) qui automatise de bout en bout la préparation du poste :

- **Outils clés :** installation de Docker, Git et des paquets essentiels.
- **Clés SSH :** génération automatique, configuration et fixation des permissions.
- **Shell Zsh :** installation de Zsh et [Oh My Zsh](https://ohmyz.sh/) avec thème personnalisé et plugins (`zsh-autosuggestions`, `z`, `zsh-syntax-highlighting`, `git`).
- **Templates Git :** `.gitignore` et `.gitconfig` préconfigurés (alias, stratégie `rebase` par défaut, identité utilisateur).
- **Sécurité & droits :** ajustement des permissions et installation du certificat d'autorité local pour Firefox et Chrome.

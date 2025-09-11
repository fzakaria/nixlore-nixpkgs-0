From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: reference allowGoReference from finalAttrs
Date: Thu, 11 Sep 2025 02:00:30 +0000
Message-ID: <441836.c3277099402@nixpkgs.nixlore.dev>
In-Reply-To: <441836@nixpkgs.nixlore.dev>
References: <441836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441836#issuecomment-3277099402
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!note]
> To reduce rebuilds, I got the following nixpkgs-review using `nixpkgs-review rev HEAD --branch $(git merge-base origin/master origin/staging)`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package revive --package golint --package u-root --package ineffassign --package pet --package gocode-gomod --package gotools --package terraform-plugin-docs --package goatcounter --package cobra-cli --package operator-sdk --package apptainer --package go-licenses --package wails --package pushup --package gox --package tinygo --package go-toml --package singularity --package fork-cleaner --package kubebuilder --package ignite-cli --package gow --package go-critic`
Commit: `1fa17f4fa34ff00147ac23dd0679b456646987c1`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- apptainer
- cobra-cli
- fork-cleaner
- go-critic
- go-licenses
- go-toml
- goatcounter
- gocode-gomod
- golint
- gotools
- gow
- gox
- ignite-cli
- ineffassign
- kubebuilder
- operator-sdk
- pet
- pushup
- revive
- singularity
- terraform-plugin-docs
- tinygo
- u-root
- wails

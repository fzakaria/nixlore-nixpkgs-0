From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: 2.6.1 -> 2.7.3
Date: Fri, 27 Mar 2026 18:59:31 +0000
Message-ID: <481536.r4023097669@nixpkgs.nixlore.dev>
In-Reply-To: <481536@nixpkgs.nixlore.dev>
References: <481536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481536#pullrequestreview-4023097669
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
/nix/store/77w3j9ddvfcscjg4yn9bbvqb1786y17s-git-credential-manager-2.7.3/bin/git-credential-manager
Required command was not provided.

Description:

Usage:
  git-credential-manager [command] [options]

Options:
  --no-ui         Do not use graphical user interface prompts
  --version       Show version information
  -?, -h, --help  Show help and usage information

Commands:
  get          [Git] Return a stored credential
  store        [Git] Store a credential
  erase        [Git] Erase a stored credential
  configure    Configure Git Credential Manager as the Git credential helper
  unconfigure  Unconfigure Git Credential Manager as the Git credential helper
  diagnose     Run diagnostics and gather logs to diagnose problems with Git Credential Manager
  azure-repos  Commands for interacting with the Azure Repos host provider
  github       Commands for interacting with the GitHub host provider
```

Reviewed-by: NickCao <NickCao@users.noreply.github.com>

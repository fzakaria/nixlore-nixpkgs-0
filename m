From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:31:42 +0000
Message-ID: <564353.rc4214686931@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.04b13f1267d5@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.04b13f1267d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214686931
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix

```suggestion
    llama-index-core
    llama-index-embeddings-openai
    llama-index-llms-openai
    nltk
```
https://github.com/run-llama/llama_index/blob/v0.14.25/pyproject.toml#L41-L46

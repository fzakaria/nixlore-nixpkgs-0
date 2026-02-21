From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Sat, 21 Feb 2026 14:56:09 +0000
Message-ID: <489368.c3938914789@nixpkgs.nixlore.dev>
In-Reply-To: <489368@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#issuecomment-3938914789
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to rebase on master after a repo-wide finalAttrs refactor commit touched a deleted file (`pkgs/os-specific/linux/sgx/sdk/default.nix`).

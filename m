From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc622Bootstrap: support aarch64-linux and riscv64-linux,haskell.compiler.ghc622Bootstrap: time out only compiles that can fall back
Date: Mon, 07 Dec 2026 20:16:52 +0000
Message-ID: <595759.c7494841927@nixpkgs.nixlore.dev>
In-Reply-To: <595759@nixpkgs.nixlore.dev>
References: <595759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595759#issuecomment-7494841927
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think writing just "`Assisted-by: LLM`" in the commit bodies conforms to our [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/0fe2d2102a47c8e87b40f62131c8854736fc90fe/CONTRIBUTING.md#automationai-policy)? See section `Transparency`:

> In the case of LLM‐based AI tooling used for commits, this **must** be in the form of an `Assisted-by:` Git commit trailer, including at least the tool name and the primary model name and version used for the contribution.

Same applies to #591060.

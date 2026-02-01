From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: move environment variables into env for structuredAttrs
Date: Sun, 01 Feb 2026 20:30:44 +0000
Message-ID: <485492.c3831954514@nixpkgs.nixlore.dev>
In-Reply-To: <485492@nixpkgs.nixlore.dev>
References: <485492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485492#issuecomment-3831954514
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that that test is already failing on hydra: https://hydra.nixos.org/job/nixpkgs/unstable/tests.stdenv.structuredAttrsByDefault.hooks.patch-shebangs.aarch64-darwin .

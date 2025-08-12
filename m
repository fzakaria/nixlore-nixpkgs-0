From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] spirv-llvm-translator: update all versions, support LLVM 20 and 21
Date: Tue, 12 Aug 2025 00:20:34 +0000
Message-ID: <432015.c3177275862@nixpkgs.nixlore.dev>
In-Reply-To: <432015@nixpkgs.nixlore.dev>
References: <432015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432015#issuecomment-3177275862
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The treefmt lint is failing for an unrelated file somehow: `pkgs/development/libraries/libxmlxx/v3.nix`?

A really old PR just got merged into staging without needing to pass lints.

Fix: https://github.com/NixOS/nixpkgs/pull/432956

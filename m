From: "axwnet" <axwnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix darwin build by disabling MLX backends
Date: Sun, 12 Jul 2026 17:10:29 +0000
Message-ID: <529079.c4952044454@nixpkgs.nixlore.dev>
In-Reply-To: <529079@nixpkgs.nixlore.dev>
References: <529079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529079#issuecomment-4952044454
X-GitHub-Login: axwnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of compiling, why not ship the precompiled binary for macOS? Obviously building from source would be better.

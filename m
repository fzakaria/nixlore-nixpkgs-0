From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix darwin build by disabling MLX backends
Date: Sun, 12 Jul 2026 18:20:30 +0000
Message-ID: <529079.c4952257163@nixpkgs.nixlore.dev>
In-Reply-To: <529079@nixpkgs.nixlore.dev>
References: <529079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529079#issuecomment-4952257163
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I recently started using Ollama via homebrew, which itself is configured via nix-darwin. No sandboxing and still somewhat managed via my host flake

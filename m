From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.28.0 -> 4.x
Date: Sun, 25 Jan 2026 00:37:09 +0000
Message-ID: <480216.c3795760698@nixpkgs.nixlore.dev>
In-Reply-To: <480216@nixpkgs.nixlore.dev>
References: <480216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480216#issuecomment-3795760698
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe variants could be added like `ollama-cpu`, `ollama-vulkan`...

https://github.com/NixOS/nixpkgs/blob/634b10c1d151ab5620b4ce6f72ec4f4d366c3b21/pkgs/top-level/all-packages.nix#L380-L383

So we could have `local-ai-cpu`, `local-ai-vulkan`...

From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samurai: 1.2 -> 1.3
Date: Sat, 10 Oct 2026 16:15:17 +0000
Message-ID: <571301.c6099572640@nixpkgs.nixlore.dev>
In-Reply-To: <571301@nixpkgs.nixlore.dev>
References: <571301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571301#issuecomment-6099572640
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit those same build errors, but it seems most are already failing on hydra:
https://hydra.nixos.org/job/nixpkgs/unstable/dart_frog_cli.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/unstable/jaspr_cli.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/unstable/mono_repo.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/unstable/rstudio.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/unstable/tuliprox.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/unstable/webdev.x86_64-linux

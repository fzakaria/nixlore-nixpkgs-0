From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Mon, 27 Oct 2025 08:21:07 +0000
Message-ID: <451846.c3450017770@nixpkgs.nixlore.dev>
In-Reply-To: <451846@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#issuecomment-3450017770
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, but feel free to open a separate PR to fix Darwin and ping me and/or NixOS/darwin-maintainers for help if you do. Hopefully we can get this merged and building again, last hydra build was in September https://hydra.nixos.org/build/310418066

Darwin support will probably need some updater workaround like previous versions.

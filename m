From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Mon, 28 Jul 2025 12:18:20 +0000
Message-ID: <428701.c3126970602@nixpkgs.nixlore.dev>
In-Reply-To: <428701@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#issuecomment-3126970602
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanirithvij sure you can add me as maintainer

I've noticed that `pass` specifies the broader `unix` umbrella-term for platforms: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/tools/security/pass/default.nix#L204 maybe we should use that instead?

>  Update: oh wait..we're already doing that :) LGTM! ❤

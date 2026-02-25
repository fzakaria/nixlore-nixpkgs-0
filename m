From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: taisei
Date: Wed, 25 Feb 2026 15:54:26 +0000
Message-ID: <477573.c3960264941@nixpkgs.nixlore.dev>
In-Reply-To: <477573@nixpkgs.nixlore.dev>
References: <477573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477573#issuecomment-3960264941
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing since this is fixed.

> The PR is merged and [Hydra successfully builds Taisei](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.taisei.x86_64-linux). Would [#464870](https://github.com/NixOS/nixpkgs/pull/464870) be eligible for backporting to 25.11, or is it too big a change for stable?

I'm not involved in maintaining meson, but I would assume it's too big to backport to stable.

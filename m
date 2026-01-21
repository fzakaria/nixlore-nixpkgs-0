From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvista: fix python 3.14 compatibility
Date: Wed, 21 Jan 2026 19:59:56 +0000
Message-ID: <480298.c3780887320@nixpkgs.nixlore.dev>
In-Reply-To: <480298@nixpkgs.nixlore.dev>
References: <480298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480298#issuecomment-3780887320
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These setters were removed and patched into PyVista 0.46.5. I am not familiar with how the nix ecosystem operates, but is it possible to simply use `0.46.5` directly without custom patches?

@user27182 great thanks, we will upgrade to 0.46.5 .

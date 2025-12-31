From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: split unwrapped package, prepare for qt6 build
Date: Wed, 31 Dec 2025 16:42:04 +0000
Message-ID: <471324.c3702491497@nixpkgs.nixlore.dev>
In-Reply-To: <471324@nixpkgs.nixlore.dev>
References: <471324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471324#issuecomment-3702491497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unwrapped package is separated so user can access the build environment with nix shell

That already worked: ``nix shell nixpkgs#krita.unwrapped``

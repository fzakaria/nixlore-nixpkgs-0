From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 1.7.8 -> 2.0.0
Date: Thu, 31 Jul 2025 12:36:14 +0000
Message-ID: <429227.c3139792461@nixpkgs.nixlore.dev>
In-Reply-To: <429227@nixpkgs.nixlore.dev>
References: <429227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429227#issuecomment-3139792461
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we bump https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/privatebin.nix#L155 to 8.4?

Why not simply use the default `php` version? Currently this is the same as `php84`

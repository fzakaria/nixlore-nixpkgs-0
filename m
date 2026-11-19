From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 10:41:38 +0000
Message-ID: <589604.c7006760739@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7006760739
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by `composer/project`? But `/var/lib/pelican/.composer` and `/var/cache/pelican/composer` both serve different purposes if that's what you mean.

I mean `/var/lib/pelican/.composer` and `/var/cache/pelican/composer` being renamed to something like `/var/lib/pelican/composer/home` and `/var/cache/pelican/composer/cache` (sorry, I meant `cache` instead of `project`) for clarity

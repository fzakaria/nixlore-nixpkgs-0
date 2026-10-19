From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: validate `extraApps` nextcloud version support
Date: Mon, 19 Oct 2026 05:47:40 +0000
Message-ID: <574937.c6260598299@nixpkgs.nixlore.dev>
In-Reply-To: <574937@nixpkgs.nixlore.dev>
References: <574937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574937#issuecomment-6260598299
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not 100% sold, because you can just check the app compatibility before updating it, like nc4nix already does for the apps in nixpkgs, even if you manually add your own apps.

The code looks fine to me, so we can merge it as there are no downsides 🤷‍♀️

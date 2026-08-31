From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 22:44:58 +0000
Message-ID: <556079.rc3899078034@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3899078034
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nodebb/nodebb-api.py b/nixos/tests/nodebb/nodebb-api.py
> @@ -0,0 +1,120 @@
> +#!/usr/bin/env python3

maybe put these files into a sub dir nixos/tests/nodebb/nodebb-api.py

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolveconf: not resetting package
Date: Mon, 21 Jul 2025 10:23:51 +0000
Message-ID: <426557.c3096073270@nixpkgs.nixlore.dev>
In-Reply-To: <426557@nixpkgs.nixlore.dev>
References: <426557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426557#issuecomment-3096073270
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be an intentional one as [networking.resolvconf.package](https://search.nixos.org/options?channel=unstable&show=networking.resolvconf.package&from=0&size=50&sort=relevance&type=packages&query=resolvconf) also noted:

> This option generally shouldn’t be set by the user.

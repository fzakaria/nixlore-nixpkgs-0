From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg-autoconf: 1.19.3 -> 1.20.2
Date: Mon, 18 Aug 2025 09:40:21 +0000
Message-ID: <434682.c3195924173@nixpkgs.nixlore.dev>
In-Reply-To: <434682@nixpkgs.nixlore.dev>
References: <434682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434682#issuecomment-3195924173
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just realized this is actually a duplicate package of xorg.utilmacros

interesting! we should definitely merge the two. `util-macros` seems like an obviously better name, but I like that `
xorg-autoconf` is built from git instead of a tarball.

Do you want to look into this?

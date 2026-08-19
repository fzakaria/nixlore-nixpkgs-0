From: "domifi" <domifi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-goodix
Date: Wed, 19 Aug 2026 13:30:54 +0000
Message-ID: <548503.c5342845995@nixpkgs.nixlore.dev>
In-Reply-To: <548503@nixpkgs.nixlore.dev>
References: <548503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548503#issuecomment-5342845995
X-GitHub-Login: domifi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps that means that an older version (or a different package for compatibility) exists in the AUR which still supports 533c.

The AUR package supporting 533c is [libfprint-2-tod1-xps9300-bin](https://aur.archlinux.org/packages/libfprint-2-tod1-xps9300-bin). It as well, pulls the files from launchpad.

I don't think we will find a zip on lenovo's page (https://download.lenovo.com/) as it seems that only Dell used the 533c sensor. It might be possible to find one on Dell's servers though, as they *did* ship some models with Ubuntu 18.04.

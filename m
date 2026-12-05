From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: 3.2.1 -> 3.3.2
Date: Sat, 05 Dec 2026 04:28:51 +0000
Message-ID: <596957.c7431866681@nixpkgs.nixlore.dev>
In-Reply-To: <596957@nixpkgs.nixlore.dev>
References: <596957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596957#issuecomment-7431866681
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get

```
> wget https://web.archive.org/web/20261203005456/https://s3proxy-alp.cdn-zlib.sk/swfs_second_public_files/soft/desktop/Z-Library_3.3.2_amd64.deb
--2026-12-04 23:26:53--  https://web.archive.org/web/20261203005456/https://s3proxy-alp.cdn-zlib.sk/swfs_second_public_files/soft/desktop/Z-Library_3.3.2_amd64.deb
Resolving web.archive.org (web.archive.org)... 207.241.237.3
Connecting to web.archive.org (web.archive.org)|207.241.237.3|:443... connected.
HTTP request sent, awaiting response... 404 NOT FOUND
2026-12-04 23:26:54 ERROR 404: NOT FOUND.
```

on two machines (one is my laptop at home; one is [build-box.nix-community.org](https://nix-community.org/community-builders/)).

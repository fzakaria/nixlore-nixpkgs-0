From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkg-config{,unwrapped}: enable structuredAttrs
Date: Sun, 23 Aug 2026 09:46:07 +0000
Message-ID: <551474.c5385365021@nixpkgs.nixlore.dev>
In-Reply-To: <551474@nixpkgs.nixlore.dev>
References: <551474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551474#issuecomment-5385365021
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:

```
--------- Report for 'x86_64-linux' ---------
8 packages built:
pkg-config
pkg-config-unwrapped
tests.pkg-config.defaultPkgConfigPackages.bzip2
tests.pkg-config.defaultPkgConfigPackages.libcurl
tests.pkg-config.defaultPkgConfigPackages.libidn
tests.pkg-config.defaultPkgConfigPackages.libssh2
tests.pkg-config.defaultPkgConfigPackages.ncurses
tests.pkg-config.defaultPkgConfigPackages.zlib
```

Can't post the full report because of https://github.com/NixOS/nixpkgs/pull/555503 .

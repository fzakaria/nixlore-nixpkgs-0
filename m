From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mods: 1.7.0 -> 1.8.1
Date: Sat, 26 Jul 2025 07:41:53 +0000
Message-ID: <425603.r3057951620@nixpkgs.nixlore.dev>
In-Reply-To: <425603@nixpkgs.nixlore.dev>
References: <425603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425603#pullrequestreview-3057951620
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a hash mismatch for the vendor hash.

```
error: hash mismatch in fixed-output derivation '/nix/store/7iwx3lr0dbws2dgrszyjdm7xd7r80p6r-mods-1.8.1-go-modules.drv':
        likely URL: (unknown)
         specified: sha256-jtSuSKy6GpWrJAXVN2Acmtj8klIQrgJjNwgyRZIyqyY=
            got:    sha256-Io6aNX7z6UvEAIt4qrxF0DA7/yqc8XIMG/bRVlE3nQU=
```

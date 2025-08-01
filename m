From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strictdoc: 0.9.3 -> 0.10.1
Date: Fri, 01 Aug 2025 07:22:13 +0000
Message-ID: <426030.c3143341561@nixpkgs.nixlore.dev>
In-Reply-To: <426030@nixpkgs.nixlore.dev>
References: <426030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426030#issuecomment-3143341561
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built it successfully with
```
nix-build -A strictdoc https://github.com/r-ryantm/nixpkgs/archive/65c2ed1cf62bf4bee549627155d6a9163e467848.tar.gz
```
and the `strictdoc` binary does its job. 

The diff is minimal and ok, this can be merged :)

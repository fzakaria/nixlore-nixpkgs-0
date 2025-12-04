From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Thu, 04 Dec 2025 23:04:48 +0000
Message-ID: <444337.c3614675549@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#issuecomment-3614675549
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation, @mdaniels5757!

Summoning @sletz!
Any idea why the previous version would build just fine, and this one only on linux, but not on mac?
```
ranlib: file: /nix/var/nix/builds/nix-4057-1035136131/source/build/lib/libfaust.a(clang_code_container.cpp.o) has no symbols
```

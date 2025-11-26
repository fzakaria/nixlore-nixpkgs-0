From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amoebax: init at 0.2.1
Date: Wed, 26 Nov 2025 18:56:11 +0000
Message-ID: <465087.c3582785240@nixpkgs.nixlore.dev>
In-Reply-To: <465087@nixpkgs.nixlore.dev>
References: <465087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465087#issuecomment-3582785240
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465087`
Commit: `b3219ff3d6881dc62dc09ce829a4f4f300698fac`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- amoebax

---

Error logs: `aarch64-darwin`

amoebax
<pre>checking for suffix of object files... o
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking for style of include used by make... GNU
checking dependency style of clang++... none
checking for gcc... no
checking for cc... cc
checking whether we are using the GNU Objective C compiler... yes
checking whether cc accepts -x objective-c... yes
checking dependency style of cc... none
checking dependency style of cc... (cached) none
checking for windres... no
checking for candle... no
checking for light... no
checking for doxygen... no
checking for /proc/self/maps... (cached) y
checking whether everything is installed to the same prefix... no
checking whether binary relocation support should be enabled... no
checking for SDL, version &gt;= 1.2.7... no
configure: error: SDL library not found.</pre>

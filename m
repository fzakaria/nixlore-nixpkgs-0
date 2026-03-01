From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-zlib: disable tests
Date: Sun, 01 Mar 2026 16:44:29 +0000
Message-ID: <494567.c3980479158@nixpkgs.nixlore.dev>
In-Reply-To: <494567@nixpkgs.nixlore.dev>
References: <494567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494567#issuecomment-3980479158
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guile maintainers didn't even update the main Guile binding to 3.0.11 due to failing Guix builds: https://codeberg.org/guix/guix/src/commit/5a08363c9ff09c5e6be2fa7b182e2ad13b9689de/gnu/packages/guile.scm#L523-L526

From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwebp: fix mingw build
Date: Thu, 09 Apr 2026 08:06:52 +0000
Message-ID: <500981.c4212615658@nixpkgs.nixlore.dev>
In-Reply-To: <500981@nixpkgs.nixlore.dev>
References: <500981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500981#issuecomment-4212615658
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try to use `pkgsCross.mingw-msvcrt-*` instead. For more info see this pr for more info: https://github.com/NixOS/nixpkgs/pull/506402

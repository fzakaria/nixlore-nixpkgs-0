From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmake: restore missing bsd.*.mk symlinks on Darwin
Date: Mon, 25 May 2026 02:41:04 +0000
Message-ID: <523510.c4531101621@nixpkgs.nixlore.dev>
In-Reply-To: <523510@nixpkgs.nixlore.dev>
References: <523510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523510#issuecomment-4531101621
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building an intermediate/bootstrap `locale` on `aarch64-darwin` using this. (No point building LLVM an extra time or two.)

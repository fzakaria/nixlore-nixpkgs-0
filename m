From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkcs11-provider: Fails to build on aarch64-darwin
Date: Mon, 09 Mar 2026 05:54:11 +0000
Message-ID: <473552.c4021335807@nixpkgs.nixlore.dev>
In-Reply-To: <473552@nixpkgs.nixlore.dev>
References: <473552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473552#issuecomment-4021335807
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, we should just remove valgrind on darwin and fix the glibc issue.

From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.superbol-studio-oss: 1.0.0 -> 1.1.0
Date: Tue, 08 Dec 2026 13:28:41 +0000
Message-ID: <594848.c7518473238@nixpkgs.nixlore.dev>
In-Reply-To: <594848@nixpkgs.nixlore.dev>
References: <594848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594848#issuecomment-7518473238
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package lock was re-added recently, https://github.com/OCamlPro/superbol-studio-oss/commit/f00f6ba6917d733115b67146ee180b190ca508c2

I guess we can remove the package-lock.json when updating it to the next released version. Or does an unstable bump make sense here?

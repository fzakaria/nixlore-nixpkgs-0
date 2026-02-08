From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: revise line in Fixed-point arguments of `mkDerivation`
Date: Sun, 08 Feb 2026 10:05:02 +0000
Message-ID: <488263.c3866868944@nixpkgs.nixlore.dev>
In-Reply-To: <488263@nixpkgs.nixlore.dev>
References: <488263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488263#issuecomment-3866868944
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I finally parsed it, the "final arguments" bit being plural really threw me off. However just converting that to singular still wouldn't fix it, I still think it is a very confusing way to put it and the revision is far more clear.
Especially given that "it" in "it will receive as its argument the final arguments" isn't super clear as to what it refers to.

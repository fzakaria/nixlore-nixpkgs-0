From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixpkgs: Unclear semantics for `config.allowUnfreePredicate`
Date: Sun, 09 Aug 2026 07:17:09 +0000
Message-ID: <545644.c5230324108@nixpkgs.nixlore.dev>
In-Reply-To: <545644@nixpkgs.nixlore.dev>
References: <545644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545644#issuecomment-5230324108
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be fixed by [#523622](https://github.com/NixOS/nixpkgs/pull/523622), can you recheck?

Would not fix this for `allowUnfreePredicate` as it is an undeclared option.

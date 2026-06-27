From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package description incomplete for kulala-core
Date: Sat, 27 Jun 2026 16:16:53 +0000
Message-ID: <536011.c4819045725@nixpkgs.nixlore.dev>
In-Reply-To: <536011@nixpkgs.nixlore.dev>
References: <536011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536011#issuecomment-4819045725
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just ripped right from the README:
> 
> > A straightforwarded, powerful, and extendable HTTP client library. It powers the [Kulala toolchain](https://kulala.app), and can be used as a standalone library.
> 
> You're ofc free to use whatever description floats your boat :)

From the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-description):
- [ ] Be short, just one sentence.
- [X] Be capitalized.
- [ ] Not start with definite (“The”) or indefinite (“A”/“An”) article.
- [ ] Not start with the package name.
  - More generally, it should not refer to the package name.
- [ ] Not end with a period (or any punctuation for that matter).
- [X] Provide factual information.
  - Avoid subjective language.

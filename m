From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Tue, 20 Oct 2026 10:33:37 +0000
Message-ID: <570194.c6288938819@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#issuecomment-6288938819
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may also be a good idea to print a deprecation warning when `runHook` is used explicitly inside the phases, like `--replace` does in `substituteInPlace`.

https://github.com/NixOS/nixpkgs/pull/576327/changes#diff-7c7ca80928136cfc73a02d5b28350bd900e331d6d304857053ffc9f7beaad576R212

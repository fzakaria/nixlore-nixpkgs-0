From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.arxiv
Date: Tue, 12 May 2026 14:47:11 +0000
Message-ID: <516190.c4431685093@nixpkgs.nixlore.dev>
In-Reply-To: <516190@nixpkgs.nixlore.dev>
References: <516190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516190#issuecomment-4431685093
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for arxiv landed on [unstable][1], hence the papis build is also [fixed][2].

Thanks for the heads-up @vcunat, I will have a look on how to backport.

[1]: https://hydra.nixos.org/build/328374208
[2]: https://hydra.nixos.org/build/328374448

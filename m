From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-09-05
Date: Wed, 09 Sep 2026 16:09:02 +0000
Message-ID: <560469.c5604970255@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469#issuecomment-5604970255
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `electron` fails with a `yarn` error
>       https://hydra.nixos.org/build/344819443/step/2/log/tail
>       Maintainers: <snippet>
>       Also observed elsewhere: https://hydra.nixos.org/build/344476652/step/2/log/tail
>       Maintainers: <snippet>

This seems to be a yarn issue, https://github.com/yarnpkg/berry/issues/7245, pinging maintainers:
@ryota-ka @pyrox0 @DimitarNestorov

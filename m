From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] h2o: backport 2.3.0-rolling-2026-06-26 fixing CVE 2026-44452
Date: Tue, 21 Jul 2026 14:48:18 +0000
Message-ID: <544241.c5035488532@nixpkgs.nixlore.dev>
In-Reply-To: <544241@nixpkgs.nixlore.dev>
References: <544241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544241#issuecomment-5035488532
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it builds…

```console
$ nix-build -A h2o --builders ""
/nix/store/b4hn62456hhkc3qvbw7yccsj43gam73l-h2o-2.3.0-rolling-2026-06-26
```

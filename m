From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: CairoMakie can't be successfully installed with nix-packaged julia on linux.
Date: Mon, 09 Feb 2026 23:00:51 +0000
Message-ID: <488756.c3874322196@nixpkgs.nixlore.dev>
In-Reply-To: <488756@nixpkgs.nixlore.dev>
References: <488756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488756#issuecomment-3874322196
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this on latest `master` with `x86_64-linux` and it built successfully, albeit with this warning:

> Warning: downloading texture atlas failed, need to re-create from scratch.

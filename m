From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Sun, 07 Jun 2026 17:48:29 +0000
Message-ID: <528642.c4643449995@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4643449995
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this PR can break https://hydra.ztier.in/job/nixpkgs/nixos-unstable-small/libffi in its current form, right?

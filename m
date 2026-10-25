From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: set meta.mainProgram
Date: Sun, 25 Oct 2026 02:00:43 +0000
Message-ID: <578548.c6392223637@nixpkgs.nixlore.dev>
In-Reply-To: <578548@nixpkgs.nixlore.dev>
References: <578548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578548#issuecomment-6392223637
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Failure in https://github.com/NixOS/nixpkgs/pull/578548#issuecomment-6391162713 are likely unrelated since [build failed on `master` too](https://hydra.nixos.org/build/349604574/step/4/log) with `patchelf` SIGABRTed, also ref https://github.com/NixOS/nixpkgs/issues/577387

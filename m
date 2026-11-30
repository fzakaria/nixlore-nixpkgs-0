From: "teesh3rt" <teesh3rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u2c: init at 2.25-unstable-2026-10-05
Date: Mon, 30 Nov 2026 15:13:58 +0000
Message-ID: <595419.c7282655080@nixpkgs.nixlore.dev>
In-Reply-To: <595419@nixpkgs.nixlore.dev>
References: <595419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595419#issuecomment-7282655080
X-GitHub-Login: teesh3rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is already packaged:
> ```sh
> $ nix shell nixpkgs#copyparty -c u2c -- --version
> 2026-10-05, v2.25
> ```

if i were to make an alias to it through `copyparty.u2c`, would that be fine? or even just make this the canonical source for u2c

@r-vdp

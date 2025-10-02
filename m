From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: switch to fetchpatch
Date: Thu, 02 Oct 2025 20:38:01 +0000
Message-ID: <448052.c3362874753@nixpkgs.nixlore.dev>
In-Reply-To: <448052@nixpkgs.nixlore.dev>
References: <448052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448052#issuecomment-3362874753
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this difference documented somewhere?

I'm not sure. I know that both `fetchpatch` and `fetchpatch2` have different drawbacks. AFAICT `fetchpatch2` does not appear on the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/).

cc @dotlambda

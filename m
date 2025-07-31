From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orbax-checkpoint: 0.11.19 -> 0.11.20
Date: Thu, 31 Jul 2025 23:16:58 +0000
Message-ID: <429169.c3141611948@nixpkgs.nixlore.dev>
In-Reply-To: <429169@nixpkgs.nixlore.dev>
References: <429169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429169#issuecomment-3141611948
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`torchrl` fails because of `vllm` being broken (fixed in #429117).

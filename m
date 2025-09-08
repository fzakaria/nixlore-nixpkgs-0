From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-08-30
Date: Mon, 08 Sep 2025 17:44:13 +0000
Message-ID: <438642.c3267296717@nixpkgs.nixlore.dev>
In-Reply-To: <438642@nixpkgs.nixlore.dev>
References: <438642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438642#issuecomment-3267296717
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `matrix-synapse` doesn't support our updated version of _python3.13-setuptools-rust-1.12.0_
  - https://hydra.nixos.org/build/306429874/nixlog/4/tail
  - I failed to find any issue or code for this [upstream](https://github.com/element-hq/synapse), either.
  - maintainers: @sumnerevans @Ma27 @fadenb @mguentner @D4ndellion @NickCao @teutat3s  (huh, many, but I don't know how to choose)

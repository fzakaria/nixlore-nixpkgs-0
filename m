From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlformat_0_30_0: init
Date: Thu, 26 Nov 2026 18:50:04 +0000
Message-ID: <593759.c7200903119@nixpkgs.nixlore.dev>
In-Reply-To: <593759@nixpkgs.nixlore.dev>
References: <593759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593759#issuecomment-7200903119
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lint check reports that `__structuredAttrs = true;` should be set. This other PR does it for every Dune packages: https://github.com/NixOS/nixpkgs/pull/534051
So perhaps I don't need to do it here ?

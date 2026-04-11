From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: 0.24.0 -> 0.25.0
Date: Sat, 11 Apr 2026 12:51:34 +0000
Message-ID: <508817.c4229451794@nixpkgs.nixlore.dev>
In-Reply-To: <508817@nixpkgs.nixlore.dev>
References: <508817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508817#issuecomment-4229451794
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a breaking change in 0.25 which requires Owi to be updated first, see https://github.com/OCamlPro/owi/pull/955#issuecomment-4223379535 ; otherwise the results are going to be nonsense.

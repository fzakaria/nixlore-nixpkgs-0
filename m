From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tyro: 0.9.27 -> 0.9.28
Date: Tue, 26 Aug 2025 10:09:45 +0000
Message-ID: <437064.c3223523583@nixpkgs.nixlore.dev>
In-Reply-To: <437064@nixpkgs.nixlore.dev>
References: <437064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437064#issuecomment-3223523583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.unsloth` is failing because of `bitsandbytes` (fixed in #436594).

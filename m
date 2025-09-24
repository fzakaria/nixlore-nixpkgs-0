From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yapsy: 1.12.2-unstable-2023-03-29 -> 1.12.2-unstable-2023-03-28 (not a downgrade)
Date: Wed, 24 Sep 2025 01:48:47 +0000
Message-ID: <445673.c3326156118@nixpkgs.nixlore.dev>
In-Reply-To: <445673@nixpkgs.nixlore.dev>
References: <445673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445673#issuecomment-3326156118
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gradience and python313Packages.nikola fail on darwin on master: https://hydra.nixos.org/build/307096193 https://hydra.nixos.org/build/307666320 https://hydra.nixos.org/build/307666336 https://hydra.nixos.org/build/307096198. The sandbox failures are also unrelated.

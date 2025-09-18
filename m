From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty{,-bin}: 1.1.3 -> 1.2.0
Date: Thu, 18 Sep 2025 07:50:44 +0000
Message-ID: <443221.c3305932285@nixpkgs.nixlore.dev>
In-Reply-To: <443221@nixpkgs.nixlore.dev>
References: <443221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443221#issuecomment-3305932285
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like hydra failed to build both on [aarch64](https://hydra.nixos.org/build/307644071) and [x86_64](https://hydra.nixos.org/build/307644071), but building it on my machine (via nixos-rebuild on latest unstable) worked just fine, that's really odd...

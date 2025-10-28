From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoind-knots Version: 29.2.knots20251010: Failed to start bitcoind.service
Date: Tue, 28 Oct 2025 17:36:32 +0000
Message-ID: <455675.c3457683004@nixpkgs.nixlore.dev>
In-Reply-To: <455675@nixpkgs.nixlore.dev>
References: <455675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455675#issuecomment-3457683004
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsodium-1.0.20` is installed

but for whatever reason the binary cannot find it since it does not use absolute path

this does not happen with bitcoin core in nixpkgs

From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoind-knots Version: 29.2.knots20251010: Failed to start bitcoind.service
Date: Sun, 02 Nov 2025 14:06:31 +0000
Message-ID: <455675.c3477988923@nixpkgs.nixlore.dev>
In-Reply-To: <455675@nixpkgs.nixlore.dev>
References: <455675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455675#issuecomment-3477988923
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is interesting. libsodium is both found and unfound:

Weird.

Anyways, fix in https://github.com/NixOS/nixpkgs/pull/457808

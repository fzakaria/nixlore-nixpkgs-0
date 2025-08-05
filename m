From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: cleanup package
Date: Tue, 05 Aug 2025 18:04:34 +0000
Message-ID: <431223.c3156101653@nixpkgs.nixlore.dev>
In-Reply-To: <431223@nixpkgs.nixlore.dev>
References: <431223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431223#issuecomment-3156101653
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Impressed that this much changes does no cause any rebuild !

It is just merging 3 files into a single `default.nix` file + some small removals. This is not very obvious from the diff, though.

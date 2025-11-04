From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nominatim: 5.1.0 -> 5.2.0
Date: Tue, 04 Nov 2025 11:17:28 +0000
Message-ID: <458062.rc2490085089@nixpkgs.nixlore.dev>
In-Reply-To: <458062.patch.3c19aa141257@nixpkgs.nixlore.dev>
References: <458062@nixpkgs.nixlore.dev> <458062.patch.3c19aa141257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458062#discussion_r2490085089
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim/package.nix b/pkgs/by-name/no/nominatim/package.nix

An [update to `python3Packages.nominatim-api`](https://github.com/eljamm/nixpkgs/commit/cad7331d9c6bcd19b4a80cee6151139c8636a26c) is also needed for the test to pass. Could someone with write permissions do this or should we create a new PR?

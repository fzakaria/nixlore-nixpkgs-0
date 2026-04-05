From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr: 0.9-unstable-2026-02-08 -> 0.10
Date: Sun, 05 Apr 2026 12:45:25 +0000
Message-ID: <500969.c4188837186@nixpkgs.nixlore.dev>
In-Reply-To: <500969@nixpkgs.nixlore.dev>
References: <500969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500969#issuecomment-4188837186
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gonsolo `nextonr` fails with a `FileNotFoundError` as it can't find a file that it expects to be in `python3Packages.apycula`. Maybe a packaging mistake.

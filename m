From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Attempt to fix Hydra build by disabling a failing test
Date: Wed, 22 Jul 2026 08:37:20 +0000
Message-ID: <544314.c5043704307@nixpkgs.nixlore.dev>
In-Reply-To: <544314@nixpkgs.nixlore.dev>
References: <544314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544314#issuecomment-5043704307
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_tiff_read_stripbytecounts_count_not_same_as_stripoffsets_count` might be fixed by https://github.com/NixOS/nixpkgs/pull/544103

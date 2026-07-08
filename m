From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gdal: 3.12.4 -> 3.13.1
Date: Wed, 08 Jul 2026 14:14:41 +0000
Message-ID: <539532.c4915724080@nixpkgs.nixlore.dev>
In-Reply-To: <539532@nixpkgs.nixlore.dev>
References: <539532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539532#issuecomment-4915724080
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should backport this PR. It is not a patch version update and also it contains some unresolved issues (`gdalMinimal` , ...).

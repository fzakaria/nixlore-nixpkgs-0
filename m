From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [staging-26.05] poppler: 26.06.0 -> 26.10.0
Date: Thu, 15 Oct 2026 06:39:29 +0000
Message-ID: <569531.c6186127394@nixpkgs.nixlore.dev>
In-Reply-To: <569531@nixpkgs.nixlore.dev>
References: <569531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569531#issuecomment-6186127394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: the gdal patch got merged upstream as https://github.com/OSGeo/gdal/commit/1dd02db61ac8442ca8f252f0e44b93fd5772e204 so why not just `fetchpatch` it?

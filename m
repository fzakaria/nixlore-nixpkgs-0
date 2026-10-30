From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: fix CVE-2026-115504
Date: Fri, 30 Oct 2026 16:56:56 +0000
Message-ID: <578692.r5715730029@nixpkgs.nixlore.dev>
In-Reply-To: <578692@nixpkgs.nixlore.dev>
References: <578692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578692#pullrequestreview-5715730029
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Its prefered to do a fetchpatch rather than sourcing/commiting the upstream change directly in nixpkgs.

https://github.com/heasarc/cfitsio/commit/113781d8aa442cf8d3c27295d9084674b8b039f2

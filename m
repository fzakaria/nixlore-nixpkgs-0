From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: 0.6.0-unstable-2026-10-29 -> 0.7.0-unstable-2026-11-17
Date: Thu, 26 Nov 2026 10:04:56 +0000
Message-ID: <593369.c7188883292@nixpkgs.nixlore.dev>
In-Reply-To: <593369@nixpkgs.nixlore.dev>
References: <593369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593369#issuecomment-7188883292
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [release notes](https://github.com/0WD0/majutsu/blob/main/NEWS.org#070---2026-11-17) state a dependency on `emacsPackages.compat` (see `Compat`), which I noticed is not explicitly declared on the derivation.

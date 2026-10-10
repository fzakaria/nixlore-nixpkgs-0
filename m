From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-08-18
Date: Sat, 10 Oct 2026 05:14:35 +0000
Message-ID: <554025.c6094112072@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025#issuecomment-6094112072
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8fff21d9cf8bfbf6149e6708fb546f97f2e18957 introduced a minor eval failure in `python3Packages.tomlkit.tests`. Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/572354

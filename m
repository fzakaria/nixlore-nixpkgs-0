From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Fri, 07 Nov 2025 22:00:56 +0000
Message-ID: <455775.c3505150320@nixpkgs.nixlore.dev>
In-Reply-To: <455775@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#issuecomment-3505150320
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change caused minor test eval failure. Proposed the possible fix as:
- https://github.com/NixOS/nixpkgs/pull/459585

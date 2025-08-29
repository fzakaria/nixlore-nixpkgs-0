From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opensearch-py: disable failing async tests
Date: Fri, 29 Aug 2025 21:51:54 +0000
Message-ID: <438356.c3238367220@nixpkgs.nixlore.dev>
In-Reply-To: <438356@nixpkgs.nixlore.dev>
References: <438356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438356#issuecomment-3238367220
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also addressed in https://github.com/NixOS/nixpkgs/pull/437778 by pinning pytest-asyncio. The latter seems cleaner to me; do you agree?

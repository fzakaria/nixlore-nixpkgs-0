From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensearch-py: skip failing tests
Date: Sat, 30 Aug 2025 16:13:38 +0000
Message-ID: <438607.c3239373973@nixpkgs.nixlore.dev>
In-Reply-To: <438607@nixpkgs.nixlore.dev>
References: <438607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438607#issuecomment-3239373973
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. There's already a PR open attempting to fix this by pinning pytest-asyncio or applying an upstream patch: https://github.com/NixOS/nixpkgs/pull/437778

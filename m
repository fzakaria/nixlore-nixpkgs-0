From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] halloy: 2025.2 -> 2025.8
Date: Sat, 02 Aug 2025 00:48:27 +0000
Message-ID: <430250.c3146068992@nixpkgs.nixlore.dev>
In-Reply-To: <430250@nixpkgs.nixlore.dev>
References: <430250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430250#issuecomment-3146068992
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to compile on all platforms; needs Rust 1.88.0, which has not been backported.

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: _ prefix attribute names that would need quoting
Date: Sun, 30 Nov 2025 10:32:00 +0000
Message-ID: <453366.c3592435196@nixpkgs.nixlore.dev>
In-Reply-To: <453366@nixpkgs.nixlore.dev>
References: <453366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453366#issuecomment-3592435196
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused minor eval failure in` staging`. Proposed a trivial fix as:
- https://github.com/NixOS/nixpkgs/pull/466522

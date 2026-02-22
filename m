From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.3.1 -> 1.3.2
Date: Sun, 22 Feb 2026 06:46:25 +0000
Message-ID: <491464.c3940301689@nixpkgs.nixlore.dev>
In-Reply-To: <491464@nixpkgs.nixlore.dev>
References: <491464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491464#issuecomment-3940301689
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused `qtwebengine` build failure due to missing added header. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/492959

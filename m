From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: 0.14.0 -> 0.14.0-unstable-2025-08-29
Date: Mon, 24 Nov 2025 06:32:25 +0000
Message-ID: <464357.c3569103957@nixpkgs.nixlore.dev>
In-Reply-To: <464357@nixpkgs.nixlore.dev>
References: <464357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464357#issuecomment-3569103957
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `sixelSupport` caused minor eval failure. Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/464482

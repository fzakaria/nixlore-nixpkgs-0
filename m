From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Sat, 24 Oct 2026 22:27:12 +0000
Message-ID: <575004.c6390319124@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#issuecomment-6390319124
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaking python3Packages.fastmcp-slim was in my opinion absolutely not necessary.

It's a tradeoff. We either break all python3Packages only compatible with mcp v1 or we break all python3Packages only compatible with mcp v2.

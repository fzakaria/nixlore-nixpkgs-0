From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymedio: drop
Date: Thu, 30 Jul 2026 21:53:32 +0000
Message-ID: <547338.r4823531401@nixpkgs.nixlore.dev>
In-Reply-To: <547338@nixpkgs.nixlore.dev>
References: <547338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547338#pullrequestreview-4823531401
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that this package is mentioned in [`pkgs/development/rocm-modules/rocm/release-attrPaths.json`](https://github.com/NixOS/nixpkgs/blob/d9594c0b5a4e20db3f1dda1e2e059dbe2dfb93af/pkgs/development/rocm-modules/release-attrPaths.json#L455).  Although it's a generated file, it [looks like](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/rocm-modules/release-attrPaths.json) people do edit it by hand in similar PRs.

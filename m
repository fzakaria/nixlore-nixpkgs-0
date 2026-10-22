From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release.nix: channel block for all supported systems
Date: Thu, 22 Oct 2026 23:18:31 +0000
Message-ID: <574420.c6353456958@nixpkgs.nixlore.dev>
In-Reply-To: <574420@nixpkgs.nixlore.dev>
References: <574420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574420#issuecomment-6353456958
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this would be implemented it probably also needs an adjustment in the docs:
https://nixos.org/manual/nixpkgs/unstable/#sec-platform-breakdown

Whether channel blocking for all supported systems is sensible (with the current build infra) i can't say. I'm a bit skeptical though.

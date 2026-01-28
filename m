From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: 0.23.0 -> 0.25.2
Date: Wed, 28 Jan 2026 10:40:40 +0000
Message-ID: <484014.c3810522527@nixpkgs.nixlore.dev>
In-Reply-To: <484014@nixpkgs.nixlore.dev>
References: <484014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484014#issuecomment-3810522527
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version [0.26.0](https://github.com/google-gemini/gemini-cli/releases/tag/v0.26.0) has been released.
However, the upstream PR google-gemini/gemini-cli#14142 introduces breaking changes for the `substituteInPlace` block on [lines 59-68](https://github.com/taranarmo/nixpkgs/blob/4e3cda28d16720a59e6bb2f3a06ba407010ff208/pkgs/by-name/ge/gemini-cli/package.nix#L59).

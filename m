From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.218.5 -> 0.218.6
Date: Sun, 11 Jan 2026 14:10:26 +0000
Message-ID: <478027.c3734605190@nixpkgs.nixlore.dev>
In-Reply-To: <478027@nixpkgs.nixlore.dev>
References: <478027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478027#issuecomment-3734605190
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this a reason why nix(os) tries to build zed on my pc?

No, that is because of a test failure that has [already been fixed](https://github.com/NixOS/nixpkgs/pull/478690) and will reach you soon. The fix has already reached nixos-unstable-small and nixos-25.11-small, if you need it sooner.

From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: 2025.12.2 -> 2026.5.4
Date: Mon, 08 Jun 2026 13:11:14 +0000
Message-ID: <527568.c4649314609@nixpkgs.nixlore.dev>
In-Reply-To: <527568@nixpkgs.nixlore.dev>
References: <527568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527568#issuecomment-4649314609
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/unstable/misskey.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/unstable/misskey.x86_64-darwin

From https://github.com/nixos/nixpkgs/issues/525627 I gather aarch64-darwin failure might be only a github actions specific issue.

And I don't think we need to fix the x86_64-darwin in this PR itself, it was failing beforehand.

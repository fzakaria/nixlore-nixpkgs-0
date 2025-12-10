From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Wed, 10 Dec 2025 22:17:10 +0000
Message-ID: <469709.c3639187520@nixpkgs.nixlore.dev>
In-Reply-To: <469709@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#issuecomment-3639187520
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also like all `nixos-rebuild` PRs, please target `staging-nixos` (yes, this is annoying, I am thinking if there is a way to avoid this but for now we need to do it because of the NixOS test rebuilds).

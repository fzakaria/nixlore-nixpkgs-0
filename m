From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: 0.12.2 -> 0.12.3
Date: Wed, 05 Nov 2025 11:39:48 +0000
Message-ID: <458784.r3421443961@nixpkgs.nixlore.dev>
In-Reply-To: <458784@nixpkgs.nixlore.dev>
References: <458784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458784#pullrequestreview-3421443961
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tag/Changelog: https://github.com/ErikReider/SwayNotificationCenter/releases/tag/v0.12.3

Diff: https://github.com/ErikReider/SwayNotificationCenter/compare/v0.12.2...v0.12.3

I checked and there are no significant changes to `meson.build` or the `PKGBUILD` they provide in-repo that should be reflected here. There are new strings with absolute paths, but we do have them in place like `/etc/os-release`.

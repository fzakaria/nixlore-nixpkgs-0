From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Slint viewer: Fix macos build, compile with gettext feature
Date: Wed, 15 Jul 2026 11:05:28 +0000
Message-ID: <541996.c4979831542@nixpkgs.nixlore.dev>
In-Reply-To: <541996@nixpkgs.nixlore.dev>
References: <541996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541996#issuecomment-4979831542
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed that it works on macos locally (running nix build on this PR on my mac and running the resulting binary works), so I'm not sure what those overrides are about. It might be outdated - the comment dates 2020, and the override dates 2023.

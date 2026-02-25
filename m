From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vintagestory-pre: init at 1.22.pre.3
Date: Wed, 25 Feb 2026 16:43:15 +0000
Message-ID: <492277.r3855456401@nixpkgs.nixlore.dev>
In-Reply-To: <492277@nixpkgs.nixlore.dev>
References: <492277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492277#pullrequestreview-3855456401
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it would be better to overrideAttrs vintagestory to reduce duplication.
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fp/fprintd-tod/package.nix

From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Wed, 05 Aug 2026 06:20:31 +0000
Message-ID: <546157.c5188297536@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5188297536
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @andersk! This will likely end up getting reverted in the short-term via https://github.com/NixOS/nixpkgs/pull/549398, but I don't see any reason we can't still make kernel module compression consistent with the in-tree parameters.

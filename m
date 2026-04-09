From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-functional-tests: move env variables into env for structuredAttrs
Date: Thu, 09 Apr 2026 10:57:08 +0000
Message-ID: <508281.r4081695828@nixpkgs.nixlore.dev>
In-Reply-To: <508281@nixpkgs.nixlore.dev>
References: <508281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508281#pullrequestreview-4081695828
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This makes sense. I think the json.sh is caused by util-linux regression that @K900 worked around in https://github.com/NixOS/nixpkgs/commit/64d65a80f2c844edb3b22277c6ebe2a33c5cdf6d on staging-next.

Reviewed-by: xokdvium <xokdvium@users.noreply.github.com>

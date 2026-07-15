From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-utils: fix aa-remove-unknown
Date: Wed, 15 Jul 2026 20:06:07 +0000
Message-ID: <542328.r4707737688@nixpkgs.nixlore.dev>
In-Reply-To: <542328@nixpkgs.nixlore.dev>
References: <542328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542328#pullrequestreview-4707737688
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah indeed, good catch! Thanks! I should have been MUCH more skeptical when i wrote https://github.com/NixOS/nixpkgs/pull/515507/commits/33961684091fb623efc13c0fb1a889b8aeb79eac and should have grepped for the functions as part of https://github.com/NixOS/nixpkgs/pull/541614, thanks for catching this.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

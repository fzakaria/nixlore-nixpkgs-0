From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: 1.0.7 -> 1.0.9
Date: Sat, 27 Dec 2025 12:58:23 +0000
Message-ID: <454733.r3614313473@nixpkgs.nixlore.dev>
In-Reply-To: <454733@nixpkgs.nixlore.dev>
References: <454733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454733#pullrequestreview-3614313473
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It might make more sense to drop this package, given NixOS' preference for systemd over other service managers, but for now, it still seems to build and the binary doesn't immediately crash.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>

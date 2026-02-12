From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.4 -> 4.15.7
Date: Thu, 12 Feb 2026 01:11:47 +0000
Message-ID: <489314.r3788269475@nixpkgs.nixlore.dev>
In-Reply-To: <489314@nixpkgs.nixlore.dev>
References: <489314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489314#pullrequestreview-3788269475
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On my side, Isabelle and vampire all seem fine. They don't need a rebuild as the z3 derivations for them don't change. Main thing I'm just worried about here is what seems like a few extra failures, especially on a patch version, but there's not much we can do about that...

Reviewed-by: sempiternal-aurora <sempiternal-aurora@users.noreply.github.com>

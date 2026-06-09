From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rns: 1.3.4 -> 1.3.5
Date: Tue, 09 Jun 2026 11:57:00 +0000
Message-ID: <529845.c4659469174@nixpkgs.nixlore.dev>
In-Reply-To: <529845@nixpkgs.nixlore.dev>
References: <529845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529845#issuecomment-4659469174
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintain away. The author of RNS has stated that the github releases won't be happening for much longer, so sticking with pip is probably the way to go, alternatively I have a http mirror that pulls from rns: deftly.net/dist - it has the signatures so files can be verified (this is what we use in openbsd's ports).

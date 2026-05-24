From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.diofant fix build; python3Packages.mpmath: 1.3.0 -> 1.4.1
Date: Sun, 24 May 2026 18:30:15 +0000
Message-ID: <502465.c4529616312@nixpkgs.nixlore.dev>
In-Reply-To: <502465@nixpkgs.nixlore.dev>
References: <502465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502465#issuecomment-4529616312
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, I'm working on updating Sage to 10.9, which is compatible with mpmath 1.4. If I don't manage to get it done by tomorrow, we could add an override to use an older version of mpmath for Sage as a stopgap for 26.05.

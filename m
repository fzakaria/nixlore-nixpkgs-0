From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: reconfigure build system
Date: Tue, 09 Dec 2025 18:48:13 +0000
Message-ID: <469356.c3633759065@nixpkgs.nixlore.dev>
In-Reply-To: <469356@nixpkgs.nixlore.dev>
References: <469356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469356#issuecomment-3633759065
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that is true. There would be slightly more work checking autoconf versions and updating for each new GCC release. I know GCC14 needs autoconf269 but I haven't checked any other GCC release.

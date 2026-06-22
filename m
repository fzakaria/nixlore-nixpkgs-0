From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semchunk: 4.0.0 -> 4.1.0
Date: Mon, 22 Jun 2026 09:34:10 +0000
Message-ID: <533828.r4542784838@nixpkgs.nixlore.dev>
In-Reply-To: <533828@nixpkgs.nixlore.dev>
References: <533828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533828#pullrequestreview-4542784838
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should also drop `mpire` dependency that is no longer used. (`mpire` becomes a package without a consumer, so we may also want to drop it too.)

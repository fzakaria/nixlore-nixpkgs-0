From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-sat: update, more tests, pull from PyPI for r-ryantm updates
Date: Thu, 16 Oct 2025 08:04:12 +0000
Message-ID: <443368.c3409689352@nixpkgs.nixlore.dev>
In-Reply-To: <443368@nixpkgs.nixlore.dev>
References: <443368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443368#issuecomment-3409689352
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased unto master and reintroduced `rec` (removed in 90e7159c559021ac4f4cc1222000f08a91feff69) to fix eval.

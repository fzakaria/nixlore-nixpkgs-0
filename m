From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] xray: 25.10.15 -> 26.2.6
Date: Sun, 15 Feb 2026 17:43:53 +0000
Message-ID: <490761.c3904897432@nixpkgs.nixlore.dev>
In-Reply-To: <490761@nixpkgs.nixlore.dev>
References: <490761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490761#issuecomment-3904897432
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason backport failed is that the version on 25.11 is older than the one in master.
Can you backport the commits from the missing updates too?

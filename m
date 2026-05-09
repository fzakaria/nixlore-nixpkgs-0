From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.facetimehd: 0.6.13 -> 0.7.0.1
Date: Sat, 09 May 2026 17:16:14 +0000
Message-ID: <510918.r4258106364@nixpkgs.nixlore.dev>
In-Reply-To: <510918@nixpkgs.nixlore.dev>
References: <510918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510918#pullrequestreview-4258106364
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the change on a MacBook Air 5,2, using linuxPackages_latest.
Without it, the flake doesn't build.
With it, it builds and works ok. (Verified using `snapshot`).

Reviewed-by: panchoh <panchoh@users.noreply.github.com>

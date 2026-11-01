From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.11.2 -> 1.12.0
Date: Sun, 01 Nov 2026 17:21:11 +0000
Message-ID: <581734.c6561293466@nixpkgs.nixlore.dev>
In-Reply-To: <581734@nixpkgs.nixlore.dev>
References: <581734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581734#issuecomment-6561293466
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes are not anywhere as breaking as the Nebula 1.11.x changes that changed ICMP behavior and necessitated changing tests, so this is good to merge. It looks like it's only "breaking" in terms of config strictness. Should be good to merge.

From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper: 2.7 -> 2.7-unstable-2026-01-13
Date: Sun, 15 Feb 2026 20:19:49 +0000
Message-ID: <490654.c3905113993@nixpkgs.nixlore.dev>
In-Reply-To: <490654@nixpkgs.nixlore.dev>
References: <490654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490654#issuecomment-3905113993
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> It might be better to just bump the version to the latest unstable head instead of patching directly in `nixpkgs`.

I ported the changes to avoid the bumping to the latest unstable. I assumed that since there are no changes introducing new functionalities that someone might need, a simple patch would be a better solution. But I can be wrong. 

Please advise if I need to update this PR to bumping to the latest/unstable head.

From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Sat, 07 Nov 2026 10:57:51 +0000
Message-ID: <551532.c6705916973@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-6705916973
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have changed the PR to target `master` instead, since the latest `staging-next` has been merged. The issue found by @dtvillafana has been fixed. I have also added the Darwin update. If we can get this merged soon I believe we can get this into 26.11 as currently its fully broken on 26.05 due to it being a very outdated version.

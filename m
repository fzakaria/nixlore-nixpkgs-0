From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.trajeR: fix build
Date: Tue, 04 Nov 2025 06:43:29 +0000
Message-ID: <457912.c3484132635@nixpkgs.nixlore.dev>
In-Reply-To: <457912@nixpkgs.nixlore.dev>
References: <457912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457912#issuecomment-3484132635
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I already created an issue (https://github.com/gitedric/trajeR/issues/10). But nixos is a bit special in that it has no strip binary. So the author won't get rejected from cran or anything. Let's hope it'll get fixed, but there's no guarantee. I thought it's better to fix it now, we can revert later

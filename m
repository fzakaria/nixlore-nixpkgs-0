From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_19.virtualbox: fix build
Date: Mon, 09 Mar 2026 06:09:35 +0000
Message-ID: <497995.c4021386907@nixpkgs.nixlore.dev>
In-Reply-To: <497995@nixpkgs.nixlore.dev>
References: <497995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497995#issuecomment-4021386907
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. As far as I can remember, VirtualBox 7.2.6 just had initial support for linux 6.19 and the VirtualBox Guest Additions. Not for the host part. Hence, this PR would add a new "feature". Instead of merging this PR, I would prefer to just wait for the next VirtualBox release.

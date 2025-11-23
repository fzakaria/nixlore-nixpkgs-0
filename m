From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: disable auto-upgrade
Date: Sun, 23 Nov 2025 19:06:56 +0000
Message-ID: <460641.c3568247721@nixpkgs.nixlore.dev>
In-Reply-To: <460641@nixpkgs.nixlore.dev>
References: <460641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460641#issuecomment-3568247721
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont see a point to do this change. `src` fetches from GitHub should remain standard, no matter if there is an auto-update script or not

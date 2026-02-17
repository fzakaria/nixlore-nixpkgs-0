From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] python3Packages.keras: 3.12.0 -> 3.12.1
Date: Tue, 17 Feb 2026 00:20:15 +0000
Message-ID: <490689.c3911138739@nixpkgs.nixlore.dev>
In-Reply-To: <490689@nixpkgs.nixlore.dev>
References: <490689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490689#issuecomment-3911138739
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport still requires using `cherry-pick -x` to record the original commit id.
Also can't we use https://github.com/keras-team/keras/releases/tag/v3.12.1 rather than updating to a new minor version?

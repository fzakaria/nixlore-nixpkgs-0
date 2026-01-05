From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSmartControl: error on launch
Date: Mon, 05 Jan 2026 21:54:39 +0000
Message-ID: <477289.c3712218000@nixpkgs.nixlore.dev>
In-Reply-To: <477289@nixpkgs.nixlore.dev>
References: <477289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477289#issuecomment-3712218000
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just figured out that `smartmontools` should also be installed manually for `GSmartControl` to work.

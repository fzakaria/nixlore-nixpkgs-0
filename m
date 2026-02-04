From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clipman: init at 3.3.3
Date: Wed, 04 Feb 2026 18:46:29 +0000
Message-ID: <484357.r3752761956@nixpkgs.nixlore.dev>
In-Reply-To: <484357@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357#pullrequestreview-3752761956
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You still need to declare the package in python-packages.nix. Ex: [483105](https://github.com/NixOS/nixpkgs/pull/483105/changes#diff-7c765cc9768cdae049f8712b4ef719bc94ec8ec2e8df2dd50ddf14c6acd4e580)
Otherwise I can't test it.

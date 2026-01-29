From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clipman: init at 3.3.3
Date: Thu, 29 Jan 2026 09:17:47 +0000
Message-ID: <484357.c3816442583@nixpkgs.nixlore.dev>
In-Reply-To: <484357@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357#issuecomment-3816442583
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a python package so it should also be declared in `python-packages.nix`. Ex: [483105](https://github.com/NixOS/nixpkgs/pull/483105/changes#diff-7c765cc9768cdae049f8712b4ef719bc94ec8ec2e8df2dd50ddf14c6acd4e580)
You should also change the pr title to `python3Packages.clipman: init at 3.3.3` since `clipman` already exists.

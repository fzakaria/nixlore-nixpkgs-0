From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gtklock: don't write config if empty
Date: Thu, 27 Aug 2026 01:49:13 +0000
Message-ID: <556882.c5433330293@nixpkgs.nixlore.dev>
In-Reply-To: <556882@nixpkgs.nixlore.dev>
References: <556882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556882#issuecomment-5433330293
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same as in the foot PR: the etc file attribute is missing

https://github.com/user-attachments/assets/c2f0283d-bc64-4c00-a21a-7189769e47eb

but `/etc/static/xdg/gtklock/config.ini` exists

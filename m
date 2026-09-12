From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/isoImage: Kernel update to 6.18.46 broke mounting of ISO during boot
Date: Sat, 12 Sep 2026 18:19:46 +0000
Message-ID: <562454.c5647792750@nixpkgs.nixlore.dev>
In-Reply-To: <562454@nixpkgs.nixlore.dev>
References: <562454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562454#issuecomment-5647792750
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to only be happening to me on bhyve. In qemu it is booting fine, so I'm going to close this since the issue might be in bhyve.

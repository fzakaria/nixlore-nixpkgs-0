From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix build on Darwin
Date: Tue, 26 May 2026 06:29:49 +0000
Message-ID: <524323.c4541136248@nixpkgs.nixlore.dev>
In-Reply-To: <524323@nixpkgs.nixlore.dev>
References: <524323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524323#issuecomment-4541136248
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just built it from 6ddc8f4cac987262aa16539578f618a3bd818191 with `nix build .#rclone` and the resulting binary is functional. Not sure why my `nixpkgs-review` doesn't like it.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 260.2 -> 260.4
Date: Sat, 19 Sep 2026 09:26:14 +0000
Message-ID: <558350.c5740755165@nixpkgs.nixlore.dev>
In-Reply-To: <558350@nixpkgs.nixlore.dev>
References: <558350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558350#issuecomment-5740755165
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another systemd reexec timeout is in https://hydra.nixos.org/build/346066894/step/20/log/tail (another channel blocker), ~but I haven't triaged that one thoroughly~ EDIT: now confirmed by the same diff as above.

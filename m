From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvgm: 0-unstable-2025-08-31 -> 0-unstable-2025-11-28
Date: Sun, 23 Nov 2025 14:11:19 +0000
Message-ID: <461981.c3567996048@nixpkgs.nixlore.dev>
In-Reply-To: <461981@nixpkgs.nixlore.dev>
References: <461981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461981#issuecomment-3567996048
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ValleyBell/libvgm/commit/71dc17e867de6d861c0286be3b21433bd487a0d4 is a breaking change. `vgmplay-libvgm` needs a bump to be compatible with this, and it prolly affects existing configuration files.

Holding back a little bit until branch-off.

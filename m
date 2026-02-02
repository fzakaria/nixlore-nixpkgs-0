From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Mon, 02 Feb 2026 17:48:11 +0000
Message-ID: <440422.c3836736519@nixpkgs.nixlore.dev>
In-Reply-To: <440422@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#issuecomment-3836736519
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hibernation currently does not work properly, but it appears to be an upstream bug: https://forums.developer.nvidia.com/t/580-105-08-regression-hibernate-s4-no-longer-powers-off-fans-stay-on-resume-still-works/351504

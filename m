From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Sat, 27 Sep 2025 09:37:01 +0000
Message-ID: <430883.c3341448700@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3341448700
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you show the kernel logs  of one of these failed boots? `journalctl -b <boot number> -k`

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: don't link `/etc/xdg/` uncoditionally
Date: Tue, 23 Jun 2026 22:22:42 +0000
Message-ID: <530382.c4783995158@nixpkgs.nixlore.dev>
In-Reply-To: <530382@nixpkgs.nixlore.dev>
References: <530382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530382#issuecomment-4783995158
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more breakage than I expected, so I'd prefer a revert and then re-send after the already identified modules are fixed.

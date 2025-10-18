From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: various improvements
Date: Sat, 18 Oct 2025 01:59:41 +0000
Message-ID: <451781.r3352477196@nixpkgs.nixlore.dev>
In-Reply-To: <451781@nixpkgs.nixlore.dev>
References: <451781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451781#pullrequestreview-3352477196
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, I've been using alternative hacks for getting rid of vconsole, by neutering the kbd package, so this is a welcome addition!

https://github.com/MatthewCroughan/nixos-musl/blob/e2944742ba83ff3743e144c14323b637ef8db74e/super-minimal.nix#L84

Reviewed-by: MatthewCroughan <MatthewCroughan@users.noreply.github.com>

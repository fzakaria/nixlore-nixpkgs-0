From: "jeltsch" <jeltsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Sun, 04 Jan 2026 18:20:46 +0000
Message-ID: <464322.c3708310060@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3708310060
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, @Majiir, for this extensive explanation. I’ll probably further look into the approach with the `rules` option. That said, getting this change backported to 25.11 sounds attractive, and if this backporting would happen rather soon, I might just wait for this and fix my `umask` settings and existing file permissions afterwards. Do you think that this change will be backported? If yes, when will it likely arrive in 25.11?

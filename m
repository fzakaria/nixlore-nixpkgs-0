From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Mon, 02 Mar 2026 18:16:00 +0000
Message-ID: <493934.c3986062415@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3986062415
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe make `pam-lastlog` NixOS test part of `util-linux.passthru.tests` given it's part of `util-linux`?

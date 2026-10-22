From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/polkit: `pkexec` refuses authentication for AD/LDAP users logged in via SSH (but logged in via TTY works!)
Date: Thu, 22 Oct 2026 15:16:19 +0000
Message-ID: <557335.c6344269952@nixpkgs.nixlore.dev>
In-Reply-To: <557335@nixpkgs.nixlore.dev>
References: <557335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557335#issuecomment-6344269952
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is an instance of https://github.com/polkit-org/polkit/issues/686.

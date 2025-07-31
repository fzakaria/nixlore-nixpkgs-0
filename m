From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Thu, 31 Jul 2025 12:11:10 +0000
Message-ID: <428972.c3139715060@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3139715060
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree having DM.enable and getty@tty1 might be a little odd however logging into uwsm through the TTY is a valid usecase and is even outlined in their README.

https://github.com/Vladimir-csp/uwsm?tab=readme-ov-file#shell-profile-integration

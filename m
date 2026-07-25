From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg-server: re-enable strictflexarrays1 on darwin
Date: Sat, 25 Jul 2026 00:38:38 +0000
Message-ID: <543662.c5075878169@nixpkgs.nixlore.dev>
In-Reply-To: <543662@nixpkgs.nixlore.dev>
References: <543662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543662#issuecomment-5075878169
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I do run with this patch and re-enabled hardening rule in my config, and I don't experience crashes on launchd socket activation. So it should work. (Obviously, I don't pull from staging.)

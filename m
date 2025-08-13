From: "respiranto" <respiranto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Wed, 13 Aug 2025 21:09:28 +0000
Message-ID: <427615.c3185838594@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3185838594
X-GitHub-Login: respiranto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@S0AndS0:

* You may have used an older version of the AUR package; my commits from today definitely only added licensing.  The previous commit is from 2025-07-14.
* The current state of the sedfiles is specifically adapted to version 0.54; it may work for 0.53, but I actually removed many no-longer-needed fixes on update for version 0.54.

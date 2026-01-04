From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix eval after #469143
Date: Sun, 04 Jan 2026 22:38:00 +0000
Message-ID: <476972.c3708489920@nixpkgs.nixlore.dev>
In-Reply-To: <476972@nixpkgs.nixlore.dev>
References: <476972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476972#issuecomment-3708489920
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i ran `nixpkgs-review` on #469143 (before this fix was merged), and it _succeeded_. not sure if that's a nixpkgs-review quirk & running it before #469143 was merged would have spotted the failure? i'd have hoped there was some simple/easy thing to do differently next time that's not too burdensome...

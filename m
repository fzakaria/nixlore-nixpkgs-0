From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-notify_push: 1.3.5 -> 1.4.0
Date: Sun, 16 Aug 2026 01:15:53 +0000
Message-ID: <552014.c5305098702@nixpkgs.nixlore.dev>
In-Reply-To: <552014@nixpkgs.nixlore.dev>
References: <552014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552014#issuecomment-5305098702
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved it by changing some Nextcloud setting and rebuilding my system.
Even running `nextcloud-setup.service` didn't put the right config in place.

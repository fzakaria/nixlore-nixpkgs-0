From: "NeoTheFox" <NeoTheFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencloud: authentication keeps resetting citing tls: internal error
Date: Tue, 03 Feb 2026 15:06:01 +0000
Message-ID: <486515.c3841888653@nixpkgs.nixlore.dev>
In-Reply-To: <486515@nixpkgs.nixlore.dev>
References: <486515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486515#issuecomment-3841888653
X-GitHub-Login: NeoTheFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the failures are intermittent. It works after enough refreshes, and even a client, for a time. Might be a bug in another module.
My setup hasn't changed, apart from NixOS upgrades, and it was working without any issues before. ACME updates the certs, and they work well for all other services and in here it's set up though NGINX, just like everything else on that system. If you have any suggestions what else I can check I'll be glad to look for it!

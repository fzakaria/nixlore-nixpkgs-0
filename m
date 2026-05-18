From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Mon, 18 May 2026 01:26:20 +0000
Message-ID: <511880.c4473384417@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4473384417
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that the module will have to be rewritten for 0.16.x. That means that if you want to run a stable system, your best bet is going to be pulling the updated derivation and module from unstable when someone gets around to making it. I guess there's not a ton of harm in having a temporary `stalwart_0_16` derivation, but I personally will not find that useful. I'd be happy to review it if someone else wants to make it.

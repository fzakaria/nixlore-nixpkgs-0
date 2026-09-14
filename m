From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Mon, 14 Sep 2026 19:17:26 +0000
Message-ID: <561555.c5669399584@nixpkgs.nixlore.dev>
In-Reply-To: <561555@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#issuecomment-5669399584
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we sure the `fix-updater-after-system-manager-shutdown.patch` patches for apple devices are no longer required?

Maybe @samestep can help us here as he introduced the patch in https://github.com/NixOS/nixpkgs/pull/522076. If we want to "keep" the patch, we somehow need to adjust it, so that it can be applied again.

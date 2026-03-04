From: "jonseppanen" <jonseppanen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 6.18.3: MT7925 WiFi driver missing (regression from 6.18.2)
Date: Wed, 04 Mar 2026 08:45:25 +0000
Message-ID: <477924.c3996102543@nixpkgs.nixlore.dev>
In-Reply-To: <477924@nixpkgs.nixlore.dev>
References: <477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477924#issuecomment-3996102543
X-GitHub-Login: jonseppanen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No windows here. No dual boot. No other OS.

I also get the same driver own error.

Countless reboots and troubleshooting steps. Only adding the module to kernel fixes it.

I tried the firmware nix package as well and it didnt work.

To note: works perfectly in lts kernel.

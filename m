From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] NetworkManager VPN plug-ins: Fix critical vulnerabilities
Date: Sun, 20 Sep 2026 22:51:47 +0000
Message-ID: <565363.c5753253266@nixpkgs.nixlore.dev>
In-Reply-To: <565363@nixpkgs.nixlore.dev>
References: <565363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565363#issuecomment-5753253266
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel validated for killing the default plugins :grin: 

Not a fan of adding `networkmanager-libreswan` given https://www.rfc-editor.org/info/rfc9395/.

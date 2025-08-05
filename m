From: "gnubufferoverflows" <gnubufferoverflows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: added EAP-PEAP
Date: Tue, 05 Aug 2025 22:59:38 +0000
Message-ID: <431081.c3156872172@nixpkgs.nixlore.dev>
In-Reply-To: <431081@nixpkgs.nixlore.dev>
References: <431081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431081#issuecomment-3156872172
X-GitHub-Login: gnubufferoverflows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Is your PR intended to fix the strongswan.conf bug as well? I can test your PR later on against my EAP-PEAP VPN, but whether it is or not will change the way I test it. I probably should have spun off the strongswan.conf stuff, but in order to test this PR on my system which is using NetworkManager, I had to deal with that bug.

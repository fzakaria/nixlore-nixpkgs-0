From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nss_latest: 3.115.1 -> 3.116"
Date: Tue, 16 Sep 2025 15:22:27 +0000
Message-ID: <443398.c3299268881@nixpkgs.nixlore.dev>
In-Reply-To: <443398@nixpkgs.nixlore.dev>
References: <443398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443398#issuecomment-3299268881
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm so tired of nss breakage and reached out to them to find out what's up with that. Will hopefully know shortly.

librewolf is on 142 and wants 3.114
firefox rapid is on 143 and wants 3.115
firefox beta/deveition  on 144 wants 3.116

Adding 3.115 as a new variant.

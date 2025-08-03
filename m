From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Sun, 03 Aug 2025 18:08:04 +0000
Message-ID: <430636.c3148608003@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#issuecomment-3148608003
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly speaking, we're probably fine keeping this GPL, but it would be nice to get signoffs from everyone involved to just relicense as MIT and not think about it. So:

(please comment on the issue in addition to checking the box, just so everything is very clear)

- [x] @vlinkz
- [x] @FedericoSchonborn 
- [x] @wineee 
- [x] @ElvishJerricco 
- [x] @eclairevoyant 
- [x] @lulu-berlin 
- [x] @FriedrichAltheide 
- [x] @bjornfor

The slideshow QML is technically GPLv3 as well, but it is also absolutely trivial so I don't think that's an issue.

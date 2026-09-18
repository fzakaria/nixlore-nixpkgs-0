From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 18 Sep 2026 14:33:41 +0000
Message-ID: <535319.c5731528851@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5731528851
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ser did you clean up `/var/lib/crowdsec` before (`sudo rm -rf `/var/lib/crowdsec`)?

yes i did, both locations: `rm -rf /var/lib/crowdsec` `rm -rf /etc/crowdsec`

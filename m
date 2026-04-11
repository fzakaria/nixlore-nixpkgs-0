From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 11 Apr 2026 11:32:21 +0000
Message-ID: <446307.c4229346656@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4229346656
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure if I accidently failed the rebasing step regarding `nixos/modules/services/security/crowdsec-firewall-bouncer.nix` ;-; Would be nice if someone could verify that everything works. According to the test it does work, however, the service is failing at the beginning, but works after the first restart.

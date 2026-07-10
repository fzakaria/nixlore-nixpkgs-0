From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: init at 1.0.29.0, nixos/immichframe: init module
Date: Fri, 10 Jul 2026 18:53:00 +0000
Message-ID: <463563.c4938527090@nixpkgs.nixlore.dev>
In-Reply-To: <463563@nixpkgs.nixlore.dev>
References: <463563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463563#issuecomment-4938527090
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, yes, it results in a ton of duplicate hardening options sprayed across nixpkgs. Further, when systemd adds a hardening option, it's obviously not going to be there by default. We really need something better.

I totally agree but that shouldn't keep us from setting the options until we have a standardized alternative.

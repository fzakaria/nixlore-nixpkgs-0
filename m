From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-qalculate: init at 0.11.3
Date: Thu, 01 Oct 2026 13:38:18 +0000
Message-ID: <568875.c5932617025@nixpkgs.nixlore.dev>
In-Reply-To: <568875@nixpkgs.nixlore.dev>
References: <568875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568875#issuecomment-5932617025
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please put this in pkgs/by-name, pkgs/kde (and the `kdePackages` scope) are for things that use the shared mkKdeDerivation tooling.

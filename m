From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Tue, 12 May 2026 14:43:38 +0000
Message-ID: <519015.r4273399706@nixpkgs.nixlore.dev>
In-Reply-To: <519015@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#pullrequestreview-4273399706
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So does this make the services located in nixpkgs manual instead? Because IMO modular services "service" (aka the service.nix) isn't exactly a "nixos" module and shouldn't belong there long term. This also goes with especially what @Lassulus is working on "Package modules".

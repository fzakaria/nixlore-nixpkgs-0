From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-stubs: 2.3.3.260113 -> 3.0.3.260530
Date: Mon, 13 Jul 2026 14:02:27 +0000
Message-ID: <540420.c4958775251@nixpkgs.nixlore.dev>
In-Reply-To: <540420@nixpkgs.nixlore.dev>
References: <540420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540420#issuecomment-4958775251
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

given that pandas-stubs is currently broken, this is a strict improvement.
hydra indicate that all the build failures are caused by this bump or the pandas bump, CC

* alpaca: @Aleksanaa @Gliczy
* crewai: @liberodark
* python313Packages.clu: @GaetanLepage
* python313Packages.crewai: @liberodark
* python313Packages.dm-sonnet: @onny
* python313Packages.layoutparser: @happysalada
* python313Packages.markitdown: @malikwirin
* python313Packages.mlcroissant: @GaetanLepage
* python313Packages.pandantic: @fabaff
* python313Packages.pandera: @bcdarwin
* python313Packages.tensorflow-datasets: @ndl
* python313Packages.unstructured-inference: @happysalada
* python314Packages.layoutparser: @happysalada
* python314Packages.pandantic: @fabaff
* python314Packages.pandera: @bcdarwin
* python314Packages.unstructured-inference: @happysalada
* unstructured-api: @happysalada

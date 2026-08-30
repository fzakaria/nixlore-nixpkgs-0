From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-server: disable failing test on aarch64-linux
Date: Sun, 30 Aug 2026 19:52:43 +0000
Message-ID: <557936.c5470899351@nixpkgs.nixlore.dev>
In-Reply-To: <557936@nixpkgs.nixlore.dev>
References: <557936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557936#issuecomment-5470899351
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to include flaky tests that sometimes make the build fail?

My machine was probably under load. If it ever shows up again (in Hydra for instance), we'll skip it.

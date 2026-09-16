From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask: 2026.7.1 -> 2026.8.0
Date: Wed, 16 Sep 2026 20:31:59 +0000
Message-ID: <558699.c5704091681@nixpkgs.nixlore.dev>
In-Reply-To: <558699@nixpkgs.nixlore.dev>
References: <558699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558699#issuecomment-5704091681
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why target master and not staging?

Rebuilds are barely too numerous, and most of them are pretty light. We often merge those dask bumps to master.

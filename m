From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dask-awkward: mark as broken for dask > 2025.4.0
Date: Mon, 27 Oct 2025 09:58:47 +0000
Message-ID: <446595.c3450433062@nixpkgs.nixlore.dev>
In-Reply-To: <446595@nixpkgs.nixlore.dev>
References: <446595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446595#issuecomment-3450433062
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forced-push:
- dropped the `dask` and `dask-awkward` update: this PR is now only about marking `dask-awkward` as broken,
- enhanced the comment as @dotlambda suggested.

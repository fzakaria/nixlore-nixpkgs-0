From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coordgenlibs: fix build with gcc 15
Date: Sat, 27 Dec 2025 21:57:12 +0000
Message-ID: <474577.c3694249994@nixpkgs.nixlore.dev>
In-Reply-To: <474577@nixpkgs.nixlore.dev>
References: <474577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474577#issuecomment-3694249994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is a good change.  I'd be strict about warnings in upstream CI and less so downstream (e.g. NixOS and other distros).

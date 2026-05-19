From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.melondsds: 0-unstable-2026-03-03 -> 0-unstable-2026-08-22
Date: Tue, 19 May 2026 13:10:46 +0000
Message-ID: <521938.c4488073393@nixpkgs.nixlore.dev>
In-Reply-To: <521938@nixpkgs.nixlore.dev>
References: <521938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521938#issuecomment-4488073393
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This core will probably needs its own `updateScript` that parses the commits from here: https://github.com/JesseTG/melonds-ds/blob/bac0256dc6a8736c5a228f57c562257e45fd49f3/cmake/FetchDependencies.cmake#L44-L53.

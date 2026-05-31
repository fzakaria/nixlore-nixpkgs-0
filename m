From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fff-nvim: 0.8.0 -> 0.8.4
Date: Sun, 31 May 2026 10:52:07 +0000
Message-ID: <526098.c4586465723@nixpkgs.nixlore.dev>
In-Reply-To: <526098@nixpkgs.nixlore.dev>
References: <526098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526098#issuecomment-4586465723
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case we're technically in the window where it's fine to backport most (non-breaking) changes to 26.05 as the branches are still very close.
But yes, we shouldn't bother with backporting future bumps.

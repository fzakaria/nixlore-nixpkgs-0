From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiledb: fix build on darwin; libpqxx: use lib.meta.availableOn to only run tests when supported
Date: Sat, 21 Feb 2026 07:39:26 +0000
Message-ID: <491215.c3938385006@nixpkgs.nixlore.dev>
In-Reply-To: <491215@nixpkgs.nixlore.dev>
References: <491215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491215#issuecomment-3938385006
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tiledb failed to evaluate on darwin cause libpqxx was broken

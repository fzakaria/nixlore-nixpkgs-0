From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyadjoint-ad: add missing dependency sympy
Date: Sun, 01 Mar 2026 18:46:37 +0000
Message-ID: <495572.c3980752794@nixpkgs.nixlore.dev>
In-Reply-To: <495572@nixpkgs.nixlore.dev>
References: <495572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495572#issuecomment-3980752794
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sympy should be added when bumping from 2025.10.0 -> 2025.10.1,  not sure why the import error was not catched before.

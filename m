From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Tue, 06 Oct 2026 23:16:33 +0000
Message-ID: <570322.c6027193830@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6027193830
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  osm2pgsql (lua (5.2) → lua5_5): Unversioned find_package(Lua). cc @NixOS/geospatial 

and

>  tilemaker (lua (5.2) → lua5_5): Upstream already builds against 5.5 headers. cc @NixOS/geospatial

Tested, both work perfectly with lua5_5.

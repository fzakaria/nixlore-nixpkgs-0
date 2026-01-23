From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2.faust2ApplBase: set version and pname
Date: Fri, 23 Jan 2026 11:09:02 +0000
Message-ID: <482979.c3789748099@nixpkgs.nixlore.dev>
In-Reply-To: <482979@nixpkgs.nixlore.dev>
References: <482979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482979#issuecomment-3789748099
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a package does not have them, we can't really query information about it correctly. This is mainly for index sites like Repology, but also for the search.nixos.org page. Also #103997

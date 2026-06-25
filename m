From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {pkgs,nixos}/README: document commit convention for drop
Date: Thu, 25 Jun 2026 14:10:47 +0000
Message-ID: <532485.c4800240562@nixpkgs.nixlore.dev>
In-Reply-To: <532485@nixpkgs.nixlore.dev>
References: <532485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532485#issuecomment-4800240562
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs don't document removals at all, and the only example we ship — jbidwatcher: remove — uses the ~7% minority form. So contributors follow it, then possibly get corrected to drop in review. This just makes the docs match what's already standard (~90% of package/module removals) and fixes that example

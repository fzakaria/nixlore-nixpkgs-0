From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: 1.2.0 -> 1.3.0
Date: Tue, 23 Jun 2026 18:33:04 +0000
Message-ID: <498787.c4782288936@nixpkgs.nixlore.dev>
In-Reply-To: <498787@nixpkgs.nixlore.dev>
References: <498787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498787#issuecomment-4782288936
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw https://github.com/NixOS/nixpkgs/pull/392239 looks like a more interesting upgrade, since it exposes the ability to build the package to use the system secret store.

on a side note, I contributed the system secret store code to shticker-book-unwritten and am disappointed nixos hasn't picked it up yet despite being published for more than a year

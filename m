From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Sun, 01 Feb 2026 02:32:50 +0000
Message-ID: <485742.c3830123523@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3830123523
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I am also wondering why do we have them listed as within the `packages.json`.

Because they are derivations and exposed in the package set to consumers.

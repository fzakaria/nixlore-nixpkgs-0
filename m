From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2026-09-18 -> 0-unstable-2026-10-06
Date: Fri, 09 Oct 2026 12:08:07 +0000
Message-ID: <570851.c6080565994@nixpkgs.nixlore.dev>
In-Reply-To: <570851@nixpkgs.nixlore.dev>
References: <570851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570851#issuecomment-6080565994
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin should be fixed with the nixpkgs-review coming soon, and the test should also be fixed as Ladybird added a new welcome page and it defaults to that tab first so it was getting stuck waiting for the `Hello World` text.

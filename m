From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.16.1 -> 8.17.1
Date: Mon, 18 Aug 2025 21:24:10 +0000
Message-ID: <429195.c3198470061@nixpkgs.nixlore.dev>
In-Reply-To: <429195@nixpkgs.nixlore.dev>
References: <429195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429195#issuecomment-3198470061
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, gi-vips needs to be fixed to depends on gi-gio.

Patch opened upstream: https://github.com/haskell-gi/haskell-gi/pull/475

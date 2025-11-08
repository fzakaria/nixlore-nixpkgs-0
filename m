From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wxGTK3{1,2,3}: fix darwin build failure; audacity: fix darwin build failure
Date: Sat, 08 Nov 2025 14:21:09 +0000
Message-ID: <459646.c3506592193@nixpkgs.nixlore.dev>
In-Reply-To: <459646@nixpkgs.nixlore.dev>
References: <459646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459646#issuecomment-3506592193
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's some sdk version issue down the dependency tree that we may have to address here too. I'll take a look.

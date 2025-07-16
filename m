From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2025.2 -> 2025.6
Date: Wed, 16 Jul 2025 14:28:17 +0000
Message-ID: <425788.c3078859778@nixpkgs.nixlore.dev>
In-Reply-To: <425788@nixpkgs.nixlore.dev>
References: <425788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425788#issuecomment-3078859778
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a duplicate of #390126. We haven't merged that pull request yet due to a bug in either the iced gui library or one of the other backend libraries that seems to be crashing the app in certain window managers (Wayland) and would like to not ship a broken package. Details can be found in that PR and linked issues.

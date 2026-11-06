From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix timing issues
Date: Fri, 06 Nov 2026 13:43:46 +0000
Message-ID: <583850.c6686246067@nixpkgs.nixlore.dev>
In-Reply-To: <583850@nixpkgs.nixlore.dev>
References: <583850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583850#issuecomment-6686246067
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! They passed for me on both linux platforms as well, but Darwin was still a problem (even beyond the e2e AI tests). I'm just disabling it there: too much whack-a-mole.

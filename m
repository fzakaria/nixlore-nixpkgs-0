From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Cosmic stable 1.1.0
Date: Wed, 24 Jun 2026 11:14:17 +0000
Message-ID: <534794.c4788630293@nixpkgs.nixlore.dev>
In-Reply-To: <534794@nixpkgs.nixlore.dev>
References: <534794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534794#issuecomment-4788630293
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unsure if the patch removal should be a revert.
It is valid to remove it as it is no longer needed - though semantically I think of it less of a revert and more of a commit that could just be folded into the update commit itself.

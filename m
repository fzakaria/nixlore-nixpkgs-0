From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: holos: build failure in restricted environment (Darwin)
Date: Sat, 30 Aug 2025 15:55:22 +0000
Message-ID: <438457.c3239363737@nixpkgs.nixlore.dev>
In-Reply-To: <438457@nixpkgs.nixlore.dev>
References: <438457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438457#issuecomment-3239363737
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless this were to eventually cause a problem in the nix ci, which is unlikely given it's been cached and unchanged, a modification to disable the tests may accompany the next holos release.

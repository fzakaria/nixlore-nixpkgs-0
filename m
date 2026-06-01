From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: segfault in ObjectSynchronizer::inflate
Date: Mon, 01 Jun 2026 23:56:19 +0000
Message-ID: <526834.c4597440398@nixpkgs.nixlore.dev>
In-Reply-To: <526834@nixpkgs.nixlore.dev>
References: <526834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526834#issuecomment-4597440398
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At 1efc1c0, openjdk failed to build. I'm going to try bisecting, I think.

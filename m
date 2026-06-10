From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add warning for unequal user for immich and postgres
Date: Wed, 10 Jun 2026 19:21:41 +0000
Message-ID: <526259.c4673649740@nixpkgs.nixlore.dev>
In-Reply-To: <526259@nixpkgs.nixlore.dev>
References: <526259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526259#issuecomment-4673649740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether we should just remove the option `services.immich.databse.user`.

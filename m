From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Fri, 01 May 2026 08:12:09 +0000
Message-ID: <515180.c4358455739@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4358455739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would be dropping quality and increasing overhead in manual work for purely aesthetical reasons.

Dropping python2 is not purely aesthetical.

> But then a working `resholve` should still be reachable from Nixpkgs.

Why? The script can use e.g. `nix run github:abathur/resholve`.

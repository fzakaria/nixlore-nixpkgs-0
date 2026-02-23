From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Removing python2 leftovers
Date: Mon, 23 Feb 2026 00:08:56 +0000
Message-ID: <479927.c3941964994@nixpkgs.nixlore.dev>
In-Reply-To: <479927@nixpkgs.nixlore.dev>
References: <479927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479927#issuecomment-3941964994
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I'm not really familiar with resholve but we should be able to use resholve to check whether a list of runtime dependencies is complete whenever xdg-utils is updated rather than at every build.

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 06 Feb 2026 16:31:27 +0000
Message-ID: <478109.c3861365903@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-3861365903
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as an [unusual downstream user](https://github.com/finix-community/finix/blob/3c59c762c163a8565d269716fa396f76b8349a18/tests/lib/driver.nix) of the nixos testing system i would love to validate that this change doesn't bring any hard dependencies on `nspawn` - sounds like there is not, but i thought it would be great to verify :)

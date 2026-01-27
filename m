From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Add nodejs as emulator for pkgsCross.ghcjs
Date: Tue, 27 Jan 2026 05:55:43 +0000
Message-ID: <483800.r3709253716@nixpkgs.nixlore.dev>
In-Reply-To: <483800@nixpkgs.nixlore.dev>
References: <483800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483800#pullrequestreview-3709253716
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nodejs-slim` seems reasonable. If that is missing something for a particular derivation, it may be good for that 1 derivation to override and full the full variant.

Reviewed-by: RossComputerGuy <RossComputerGuy@users.noreply.github.com>

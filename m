From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 11 Sep 2026 12:11:02 +0000
Message-ID: <544033.rc3988978959@nixpkgs.nixlore.dev>
In-Reply-To: <544033.rc3986402583@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.rc3986402583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3988978959
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix

(pinging Julia maintainers) @NickCao @joshniemela @thomasjm @taranarmo is there a reason we're not using any of the seemingly available options to build Julia with system libraries? This is not just a Cantor problem, that's an everything problem.

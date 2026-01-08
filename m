From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.syntax-highlighting: init at version 2.0.2
Date: Thu, 08 Jan 2026 00:47:56 +0000
Message-ID: <477596.c3721442482@nixpkgs.nixlore.dev>
In-Reply-To: <477596@nixpkgs.nixlore.dev>
References: <477596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477596#issuecomment-3721442482
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you might want to instead package https://github.com/cav71/syntax-highlighting-ng and vendor the patch from https://github.com/cav71/syntax-highlighting-ng/pull/18. There's also https://ankiweb.net/shared/info/272582198, but I couldn't find a repo for it, so someone would have to make one before it could be packaged.

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel.configfile: use writeText instead of passAsFile
Date: Thu, 12 Mar 2026 09:52:46 +0000
Message-ID: <498931.r3935258135@nixpkgs.nixlore.dev>
In-Reply-To: <498931@nixpkgs.nixlore.dev>
References: <498931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498931#pullrequestreview-3935258135
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks okay.  I assume passAsFile is not necessary with structured attrs?  Could go to staging-nixos.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>

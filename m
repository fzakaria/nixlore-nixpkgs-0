From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/treewide: use security.pam.pam_unixModulePath everywhere
Date: Tue, 21 Jul 2026 13:00:11 +0000
Message-ID: <535402.c5034343343@nixpkgs.nixlore.dev>
In-Reply-To: <535402@nixpkgs.nixlore.dev>
References: <535402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535402#issuecomment-5034343343
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge this in a bit, all changes done here are now noops for anyone not overriding `pam_unixModulePath`

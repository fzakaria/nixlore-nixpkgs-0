From: "RobertCraigie" <RobertCraigie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Tue, 08 Dec 2026 08:48:38 +0000
Message-ID: <447604.c7511405018@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-7511405018
X-GitHub-Login: RobertCraigie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I'm still interested in getting glide into nixpkgs, but candidly I think the releases over the last year have not met the bar for nixpkgs inclusion as I was not releasing firefox updates as quickly as I should have been. imo there should be a new release every ~2 weeks to make sure glide isn't lagging behind on security fixes, which is even more relevant today than it was previously. (the longest stretch without a release was 2 months, average of 1 month)

I've updated this branch to the latest glide version. In the meantime like @.zzzealed mentioned there is a binary flake at https://github.com/glide-browser/glide.nix if that is acceptable.

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Tue, 23 Jun 2026 20:43:40 +0000
Message-ID: <525919.c4783296381@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4783296381
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i got these same warnings on my system after updating to Zokor. and as a result, I boot to a black screen with a white underscore. My current "fix" is just using sddm instead of gdm.

That's unlikely to be related. File a new issue with your system logs. This is just a warning (and frankly at this point might just be worth closing out).

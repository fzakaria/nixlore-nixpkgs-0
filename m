From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duat: 0.7.7 -> 0.10.0
Date: Wed, 03 Dec 2025 08:02:46 +0000
Message-ID: <465828.c3605557219@nixpkgs.nixlore.dev>
In-Reply-To: <465828@nixpkgs.nixlore.dev>
References: <465828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465828#issuecomment-3605557219
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 Could you please either figure out a Nix way to cleanly compile its configuration, or remove it?

This requires cargo, rustc and cc to be in its PATH. Didn't you test it more? Yes, it was my negligence. I shouldn't have put this in. I sincerely apologize to everyone here.

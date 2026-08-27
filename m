From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autopen: init at 0.2.0
Date: Thu, 27 Aug 2026 18:37:27 +0000
Message-ID: <545457.c5443614058@nixpkgs.nixlore.dev>
In-Reply-To: <545457@nixpkgs.nixlore.dev>
References: <545457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545457#issuecomment-5443614058
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve split out the Nix signing utilities into https://github.com/NixOS/nixpkgs/pull/549373, as it makes more sense to review those in the context of the packages that use them. This is just a straightforward package addition now.

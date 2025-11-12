From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.8.19 -> 0.4.8.20
Date: Wed, 12 Nov 2025 01:33:14 +0000
Message-ID: <460824.c3519466580@nixpkgs.nixlore.dev>
In-Reply-To: <460824@nixpkgs.nixlore.dev>
References: <460824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460824#issuecomment-3519466580
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this fixes a medium-severity remote crash vulnerability (see the linked release announcement above), this may be worth tagging as security fix and for a backport to 25.05? Unsure, will leave that to the discretion of the maintainers/committers.

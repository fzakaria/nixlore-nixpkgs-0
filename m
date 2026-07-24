From: "domcyrus" <domcyrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustnet: 1.3.0 -> 1.5.0
Date: Fri, 24 Jul 2026 15:53:16 +0000
Message-ID: <533408.c5071764642@nixpkgs.nixlore.dev>
In-Reply-To: <533408@nixpkgs.nixlore.dev>
References: <533408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533408#issuecomment-5071764642
X-GitHub-Login: domcyrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, maintainer here of rustnet. v1.4.0 is good to ship, no packaging changes needed on the nixpkgs side. Note that v1.5.0 is already out, but as far as I understand, merging this will let r-ryantm pick it up in its next cycle.

@dvaerum as the package maintainer you should be able to merge this directly by commenting `@NixOS/nixpkgs-merge-bot merge`.

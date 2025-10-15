From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyipv8: 3.0.2197-unstable-2025-07-29 -> 3.1; tribler: 8.2.3 -> 8.2.3-unstable-2025-10-14
Date: Wed, 15 Oct 2025 00:03:36 +0000
Message-ID: <444792.c3404025587@nixpkgs.nixlore.dev>
In-Reply-To: <444792@nixpkgs.nixlore.dev>
References: <444792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444792#issuecomment-3404025587
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a draft because tribler's released version requires a version of pyipv8 that is incompatible with this. I just tried updating tribler and pyipv8 to HEAD, but tribler will need #448414 for that to work, I think.

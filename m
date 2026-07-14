From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: fix build on Darwin
Date: Tue, 14 Jul 2026 04:47:18 +0000
Message-ID: <541651.c4965486999@nixpkgs.nixlore.dev>
In-Reply-To: <541651@nixpkgs.nixlore.dev>
References: <541651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541651#issuecomment-4965486999
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems like all of these are getting reverted https://github.com/NixOS/nixpkgs/pull/536365

They will be, but we're targetting staging there, so it won't be in master for a few weeks. This is a temporary fix to tide us over until then.

From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma6: fix fingerprint unlocking
Date: Fri, 28 Nov 2025 23:33:04 +0000
Message-ID: <466094.c3590695064@nixpkgs.nixlore.dev>
In-Reply-To: <466094@nixpkgs.nixlore.dev>
References: <466094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466094#issuecomment-3590695064
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think probably `p11Auth = false;` should also be set? However I have no means to test it

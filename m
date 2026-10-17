From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Sat, 17 Oct 2026 21:25:43 +0000
Message-ID: <551532.c6241339860@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-6241339860
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no point in getting this PR reviewed and merged yet as it is not complete. Still waiting on the next `staging-next` update and then I can add the sparse rust repos, build the Rust part of the "python" package and then make sure that the split tunneling and the new connection options work too. Last time I checked we might have to create a plugin for NetworkManager, but I will do them all after I can actually build the Rust part

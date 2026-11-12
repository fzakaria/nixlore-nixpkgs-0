From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of aws-lc in Rust crates
Date: Thu, 12 Nov 2026 11:35:09 +0000
Message-ID: <570938.c6822483877@nixpkgs.nixlore.dev>
In-Reply-To: <570938@nixpkgs.nixlore.dev>
References: <570938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570938#issuecomment-6822483877
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure whether this is relevant to the discussion, but `matrix-tuwunel` doesn't build anymore complaining that it can't find a system installation of aws-lc. See the [Hydra failure](https://hydra.nixos.org/build/352621519):


Should be fixed as of #585169 (merged yesterday).

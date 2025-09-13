From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libgbm`: fails to launch on aarch64-darwin
Date: Sat, 13 Sep 2025 05:05:59 +0000
Message-ID: <442506.c3287589783@nixpkgs.nixlore.dev>
In-Reply-To: <442506@nixpkgs.nixlore.dev>
References: <442506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442506#issuecomment-3287589783
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgbm is 1) a library 2) not a thing that makes any sense on Darwin. Why are you trying to run it?

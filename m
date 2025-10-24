From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: fix desktop executable name
Date: Fri, 24 Oct 2025 19:52:59 +0000
Message-ID: <454825.c3444698662@nixpkgs.nixlore.dev>
In-Reply-To: <454825@nixpkgs.nixlore.dev>
References: <454825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454825#issuecomment-3444698662
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just need someone with merge permissions to add it to the queue. That sometimes takes a while. 

If you need it now, you can simply add it with `pkgs.callPackage ./path/to/bluej.nix { };` in your config

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rclone: can't build on x86_64-darwin
Date: Mon, 01 Sep 2025 21:42:13 +0000
Message-ID: <437470.c3243291065@nixpkgs.nixlore.dev>
In-Reply-To: <437470@nixpkgs.nixlore.dev>
References: <437470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437470#issuecomment-3243291065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is because https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/sync/rclone/default.nix#L71 but I cannot reproduce that on the community builder.

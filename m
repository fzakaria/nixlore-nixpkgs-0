From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-console: crash when exiting kgx application + other gtk apps
Date: Fri, 05 Sep 2025 17:40:44 +0000
Message-ID: <434889.c3259245772@nixpkgs.nixlore.dev>
In-Reply-To: <434889@nixpkgs.nixlore.dev>
References: <434889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434889#issuecomment-3259245772
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvidia-x11.production` (`580.*`), which was higher than `latest` (thus also being `nvidia-x11.latest`) got reverted back to `570.*` in https://github.com/NixOS/nixpkgs/pull/435026.

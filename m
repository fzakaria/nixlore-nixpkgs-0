From: "czadikem" <czadikem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/jellyseerr: fails to start if configDir is changed
Date: Mon, 19 Jan 2026 17:35:34 +0000
Message-ID: <457739.c3769498765@nixpkgs.nixlore.dev>
In-Reply-To: <457739@nixpkgs.nixlore.dev>
References: <457739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457739#issuecomment-3769498765
X-GitHub-Login: czadikem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting UID and GID overrides for the serviceConfig and it didn't work same with User Group.

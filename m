From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Tue, 27 Jan 2026 15:43:25 +0000
Message-ID: <483633.rc2732644322@nixpkgs.nixlore.dev>
In-Reply-To: <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev> <483633.patch.5b2d48f1a1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#discussion_r2732644322
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch b/pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch
> @@ -0,0 +1,12 @@
> +diff --git a/package.json b/package.json
> +index 60c0521..23e7296 100644

These two lines can be removed.

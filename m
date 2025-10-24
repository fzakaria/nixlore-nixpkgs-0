From: "brightmeows" <brightmeows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Fri, 24 Oct 2025 08:01:40 +0000
Message-ID: <439674.rc2459236725@nixpkgs.nixlore.dev>
In-Reply-To: <439674.rc2459154452@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev> <439674.rc2459154452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#discussion_r2459236725
X-GitHub-Login: brightmeows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portaudio-java/package.nix b/pkgs/by-name/po/portaudio-java/package.nix

`gradle` should automantic choose the `jdk`, right? or, is it needed to let user choose the `jdk/gradle` package for building?

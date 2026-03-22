From: "Brisingr05" <Brisingr05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add nautilus to systemPackages
Date: Sun, 22 Mar 2026 02:41:32 +0000
Message-ID: <461501.c4105165806@nixpkgs.nixlore.dev>
In-Reply-To: <461501@nixpkgs.nixlore.dev>
References: <461501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461501#issuecomment-4105165806
X-GitHub-Login: Brisingr05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it may be better to add a `xdg.portal.gnome.enable` option which adds `nautilus` as well instead of having this logic special-cased inside the niri module. That way also other users would benefit from this. WDYT?

Other than niri and GNOME, do any DE/WM use the GNOME portal?

From: "iWisp360" <iWisp360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sun, 22 Mar 2026 01:46:21 +0000
Message-ID: <501400.c4105099156@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#issuecomment-4105099156
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Also, none of the checklist boxes are ticked. It'd be great to at least confirm that webkitgtk_6_0/webkitgtk_4_1 still build after the restructure and that wpewebkit actually builds from scratch.

Due to the immensity of the webkit stack, both gtk and wpe ports, I am unable to complete the build process on my PC and VPS, however, configurePhase completes successfully when I was testing

EDIT: all 3 packages builds

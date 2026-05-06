From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qmk_hid, qmk-udev-rules: update versions, add telometto as maintainer
Date: Wed, 06 May 2026 09:47:30 +0000
Message-ID: <517243.rc3194480629@nixpkgs.nixlore.dev>
In-Reply-To: <517243.patch.0ea4cfc238c5@nixpkgs.nixlore.dev>
References: <517243@nixpkgs.nixlore.dev> <517243.patch.0ea4cfc238c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517243#discussion_r3194480629
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmk_hid/package.nix b/pkgs/by-name/qm/qmk_hid/package.nix
> @@ -36,7 +36,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      description = "Commandline tool for interactng with QMK devices over HID";

The description contains a typo: "interactng" should be "interacting".

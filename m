From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmeters: unstable-2025-12-15 -> 1.4.1
Date: Sat, 16 May 2026 21:27:34 +0000
Message-ID: <521029.rc3253541358@nixpkgs.nixlore.dev>
In-Reply-To: <521029.patch.41845b3c0d81@nixpkgs.nixlore.dev>
References: <521029@nixpkgs.nixlore.dev> <521029.patch.41845b3c0d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521029#discussion_r3253541358
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix

Need to add `vulkan-loader` here for spectrogram.

From: "cterence" <cterence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chat-linux: 5.29.23-1 -> 5.39.24-1
Date: Thu, 08 Jan 2026 14:48:57 +0000
Message-ID: <477743.rc2672656415@nixpkgs.nixlore.dev>
In-Reply-To: <477743.rc2668999977@nixpkgs.nixlore.dev>
References: <477743@nixpkgs.nixlore.dev> <477743.rc2668999977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477743#discussion_r2672656415
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chat-linux/package.nix b/pkgs/by-name/go/google-chat-linux/package.nix

Sorry I thought that there would always be a hash mismatch when changing the version. Using `lib.fakeHash` generated new hashes, PR updated.

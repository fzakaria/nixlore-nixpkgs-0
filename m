From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-ui: 2.2.0 -> 2.8.1
Date: Tue, 02 Dec 2025 18:58:53 +0000
Message-ID: <467089.rc2582461734@nixpkgs.nixlore.dev>
In-Reply-To: <467089.rc2581443414@nixpkgs.nixlore.dev>
References: <467089@nixpkgs.nixlore.dev> <467089.rc2581443414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467089#discussion_r2582461734
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix

I do agree that we should include rclone in in the rclone-ui like so, though it is outside the scope of my PR, so only if this works and it is not blocking for merging the PR I think we should include it 😊 feel free to make an additional patch to prevent the download if you believe this is important for this PR.

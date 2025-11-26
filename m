From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopia: 0.22.0 -> 0.22.2
Date: Wed, 26 Nov 2025 14:42:59 +0000
Message-ID: <465038.c3581639801@nixpkgs.nixlore.dev>
In-Reply-To: <465038@nixpkgs.nixlore.dev>
References: <465038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465038#issuecomment-3581639801
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [kopia/kopia@v0.22.0...v0.22.2#diff-ffb73a59319651106e974483ac94258680c9640d42bc9c66aafdff535c4bd9beR20](https://github.com/kopia/kopia/compare/v0.22.0...v0.22.2#diff-ffb73a59319651106e974483ac94258680c9640d42bc9c66aafdff535c4bd9beR20) [kopia/kopia@v0.22.0...v0.22.2#diff-e5db00ad1563042bbeee0a60d531e319471dc181d53bfaaa863fdd27496e5b0bR9](https://github.com/kopia/kopia/compare/v0.22.0...v0.22.2#diff-e5db00ad1563042bbeee0a60d531e319471dc181d53bfaaa863fdd27496e5b0bR9)
> 
> Are these commands never used? Why didn't we substitute them?

That's a great catch. I've personally never used kopia's webdav mount capabilities, only via rclone.

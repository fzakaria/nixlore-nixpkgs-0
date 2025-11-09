From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2_1_34: init at 1.34.1+rke2r1
Date: Sun, 09 Nov 2025 05:12:51 +0000
Message-ID: <458790.r3439407791@nixpkgs.nixlore.dev>
In-Reply-To: <458790@nixpkgs.nixlore.dev>
References: <458790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458790#pullrequestreview-3439407791
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Manually [tested](https://github.com/azey7f/nixos-servers/blob/0639ce0fc0bebd126ff9580f1b864df4000bec5e/config/rke2/default.nix#L53) this on my cluster since I needed calico v3.30, works well.

PS: Feel free to ping me in future RKE2 PRs as well if you'd like, officially I'm not a maintainer until #447847 is merged (and even then I'll mostly be focusing on the module) but I don't mind the notifs and sometimes I'll chip in with a review.

Reviewed-by: maevii <maevii@users.noreply.github.com>

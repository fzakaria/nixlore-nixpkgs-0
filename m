From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.38.8 -> 1.39.1
Date: Tue, 11 Aug 2026 10:16:55 +0000
Message-ID: <550962.rc3757055049@nixpkgs.nixlore.dev>
In-Reply-To: <550962.patch.a3f12504d299@nixpkgs.nixlore.dev>
References: <550962@nixpkgs.nixlore.dev> <550962.patch.a3f12504d299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550962#discussion_r3757055049
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix

Could you remove this? It builds fine on 32bit now.

From: "tom-ricci" <tom-ricci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Tue, 13 Jan 2026 21:49:23 +0000
Message-ID: <479767.c3746722549@nixpkgs.nixlore.dev>
In-Reply-To: <479767@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#issuecomment-3746722549
X-GitHub-Login: tom-ricci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried it with `nix run github:jys1670/nixpkgs/jetbrains-jdk-env-fix#jetbrains.idea`, and it solves all my issues from https://github.com/NixOS/nixpkgs/issues/467636#issuecomment-3649741852

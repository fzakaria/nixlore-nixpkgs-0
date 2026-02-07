From: "swagtop" <swagtop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 07 Feb 2026 20:53:07 +0000
Message-ID: <479368.c3865423646@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3865423646
X-GitHub-Login: swagtop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious why a JSON file is used to store the hashes, rather than a Nix file? I've seen multiple packages store its hashes like this now. Is it just because the tooling for storing JSON is better?

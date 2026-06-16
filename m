From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cfn-lint: disable tests that fail
Date: Tue, 16 Jun 2026 14:47:04 +0000
Message-ID: <532345.c4720053358@nixpkgs.nixlore.dev>
In-Reply-To: <532345@nixpkgs.nixlore.dev>
References: <532345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532345#issuecomment-4720053358
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh god that is a lot of rebuilds... so maybe it only happens on my end?

nix build nixpkgs#python312Packages.cfn-lint

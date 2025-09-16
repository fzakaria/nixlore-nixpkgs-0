From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nushell: init module
Date: Tue, 16 Sep 2025 21:22:24 +0000
Message-ID: <443544.c3300396244@nixpkgs.nixlore.dev>
In-Reply-To: <443544@nixpkgs.nixlore.dev>
References: <443544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443544#issuecomment-3300396244
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reads like a home-manager module, and even uses a lot of home-manager specific things like `lib.hm`. This won't work on NixOS as it is.

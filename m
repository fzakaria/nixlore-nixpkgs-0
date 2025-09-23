From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ionic-cli: init at 7.2.1
Date: Tue, 23 Sep 2025 13:00:55 +0000
Message-ID: <445463.c3323920323@nixpkgs.nixlore.dev>
In-Reply-To: <445463@nixpkgs.nixlore.dev>
References: <445463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445463#issuecomment-3323920323
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodePackages` is deprecated and shouldn't be populated anymore. move it to `pkgs/by-name` instead

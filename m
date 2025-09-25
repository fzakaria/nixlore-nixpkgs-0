From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {xorg-server,xvfb}: refactor, move to pkgs/by-name, and rename from xorg.xorgserver
Date: Thu, 25 Sep 2025 14:46:19 +0000
Message-ID: <446052.c3334542999@nixpkgs.nixlore.dev>
In-Reply-To: <446052@nixpkgs.nixlore.dev>
References: <446052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446052#issuecomment-3334542999
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably better like this (the first stage darwin build is not part of the global package set)

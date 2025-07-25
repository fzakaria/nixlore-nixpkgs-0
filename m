From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: run0: enable setLoginUid, disable pamMount
Date: Fri, 25 Jul 2025 22:05:33 +0000
Message-ID: <428459.c3120516455@nixpkgs.nixlore.dev>
In-Reply-To: <428459@nixpkgs.nixlore.dev>
References: <428459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428459#issuecomment-3120516455
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is prior art in https://github.com/NixOS/nixpkgs/pull/423642, but that was closed (as far as i can see, too big changes with little gain). I do believe we should fix these defaults though, these two are actually somewhat broken.

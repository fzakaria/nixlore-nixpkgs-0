From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyserial: modernize and migrate to pyproject
Date: Fri, 22 May 2026 13:32:09 +0000
Message-ID: <523005.c4519136418@nixpkgs.nixlore.dev>
In-Reply-To: <523005@nixpkgs.nixlore.dev>
References: <523005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523005#issuecomment-4519136418
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same output before and after. Sad that we have to waste so much compute for 3k+ useless rebuilds.

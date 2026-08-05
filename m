From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks-{web,desktop}: synchronize updating gomuks-desktop with gomuks-web
Date: Wed, 05 Aug 2026 18:23:01 +0000
Message-ID: <547270.c5195642287@nixpkgs.nixlore.dev>
In-Reply-To: <547270@nixpkgs.nixlore.dev>
References: <547270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547270#issuecomment-5195642287
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-update -u gomuks-web` still succeeds with the recent changes silencing `nixpkgs-vet`. Not sure this is a best practice though.

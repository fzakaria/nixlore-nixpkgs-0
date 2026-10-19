From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire-module-xrdp: init at 0.2
Date: Mon, 19 Oct 2026 22:48:34 +0000
Message-ID: <566658.c6279057508@nixpkgs.nixlore.dev>
In-Reply-To: <566658@nixpkgs.nixlore.dev>
References: <566658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566658#issuecomment-6279057508
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks line `__structuredAttrs = true;` isn't necessary

iirc I added that line because otherwise it fails nixpkgs-vet. I made the other two changes that you suggested.

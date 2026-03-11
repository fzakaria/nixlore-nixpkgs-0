From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/docker-rootless.nix: Docker fails to start in rootless mode
Date: Wed, 11 Mar 2026 11:41:40 +0000
Message-ID: <498639.c4038639261@nixpkgs.nixlore.dev>
In-Reply-To: <498639@nixpkgs.nixlore.dev>
References: <498639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498639#issuecomment-4038639261
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't find it via bisect. Updated unstable again and it worked like a charm, without errors for subuid and subgid.

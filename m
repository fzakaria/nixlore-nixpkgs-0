From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: fix virt-secret-init-encryption
Date: Thu, 05 Mar 2026 13:15:05 +0000
Message-ID: <496839.c4004985676@nixpkgs.nixlore.dev>
In-Reply-To: <496839@nixpkgs.nixlore.dev>
References: <496839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496839#issuecomment-4004985676
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the service also requires `pkgs.coreutils` in service PATH I guess?

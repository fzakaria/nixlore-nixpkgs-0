From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Add missing options to VLAN
Date: Wed, 25 Mar 2026 14:13:45 +0000
Message-ID: <503063.r4007017990@nixpkgs.nixlore.dev>
In-Reply-To: <503063@nixpkgs.nixlore.dev>
References: <503063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503063#pullrequestreview-4007017990
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Validating {Egress,Ingress}QOSMaps is non-trivial, so it's probably not worth it.

Reviewed-by: Stebalien <Stebalien@users.noreply.github.com>

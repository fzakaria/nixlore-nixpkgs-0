From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 02:04:38 +0000
Message-ID: <512100.rc3223263741@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc3119756900@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc3119756900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3223263741
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-common-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-common-inputs.nix

https://github.com/NixOS/nixpkgs/pull/511070 got dropped. We’re sticking with Apple’s libiconv implementation for now, which should have a fine license.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Sun, 04 Jan 2026 14:32:57 +0000
Message-ID: <473282.c3708137642@nixpkgs.nixlore.dev>
In-Reply-To: <473282@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#issuecomment-3708137642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix is input Addressed. The derivation changes constantly. That's Sandro's point.
> 
> Say we bump glibc. This now forces you to restart dbus even though dbus version did not change.

Yep 😅 that's nicely summarized.

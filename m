From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Add missing network options to type checker
Date: Sat, 04 Apr 2026 05:30:14 +0000
Message-ID: <506245.c4186434569@nixpkgs.nixlore.dev>
In-Reply-To: <506245@nixpkgs.nixlore.dev>
References: <506245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506245#issuecomment-4186434569
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added back the removed `BlackList` option so `assertRemoved` works.

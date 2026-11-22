From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.9 -> 1.10.10
Date: Sun, 22 Nov 2026 13:34:13 +0000
Message-ID: <578210.c7079904375@nixpkgs.nixlore.dev>
In-Reply-To: <578210@nixpkgs.nixlore.dev>
References: <578210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578210#issuecomment-7079904375
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1.10.11 update is a bit more complicated due to upstream moving toward running Tor in a sandbox. Here's how I did it: https://github.com/emmanuelrosa/btc-clients-nix/blob/master/pkgs/bisq/default.nix

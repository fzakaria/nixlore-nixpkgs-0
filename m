From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming/faster-whisper: fix sherpa stt library dependency match
Date: Sun, 01 Mar 2026 22:04:54 +0000
Message-ID: <495627.rc2869878598@nixpkgs.nixlore.dev>
In-Reply-To: <495627.patch.ed83312fbc8d@nixpkgs.nixlore.dev>
References: <495627@nixpkgs.nixlore.dev> <495627.patch.ed83312fbc8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495627#discussion_r2869878598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix

needs to match this string

From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/jitsi: Add missing dependency for breakout rooms
Date: Thu, 31 Jul 2025 15:37:29 +0000
Message-ID: <429837.c3140437975@nixpkgs.nixlore.dev>
In-Reply-To: <429837@nixpkgs.nixlore.dev>
References: <429837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429837#issuecomment-3140437975
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how about using `services.prosody.package = lib.mkDefault ...` ?

fixed.

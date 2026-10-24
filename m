From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: patch more hardcoded ffmpeg
Date: Sat, 24 Oct 2026 12:59:54 +0000
Message-ID: <577439.c6384513004@nixpkgs.nixlore.dev>
In-Reply-To: <577439@nixpkgs.nixlore.dev>
References: <577439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577439#issuecomment-6384513004
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However that's probably not sustainable but upstream can get rid of the hardcoded paths with the `v0.19.0` release:

> FFmpeg 5 is deprecated and will be removed from Frigate in 0.19.

https://github.com/blakeblackshear/frigate/releases/tag/v0.18.0

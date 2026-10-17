From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sat, 17 Oct 2026 05:38:47 +0000
Message-ID: <574874.c6230274110@nixpkgs.nixlore.dev>
In-Reply-To: <574874@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#issuecomment-6230274110
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Readest's WebKitGTK build had TTS/audio problems in my setup.

Could you please share more details about this and ideally provide instructions to reproduce it?

Switching to CEF seems pretty involved and I personally would rather we avoid it if we can, especially if upstream can fix the TTS issue, thus benefiting all users.

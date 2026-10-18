From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add dvd support into ffmpeg and ffmpeg-headless
Date: Sun, 18 Oct 2026 07:16:56 +0000
Message-ID: <570021.c6247046395@nixpkgs.nixlore.dev>
In-Reply-To: <570021@nixpkgs.nixlore.dev>
References: <570021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570021#issuecomment-6247046395
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched them to be enabled on small. Should I do the same for `withBluray`? upbrr also uses that feature, and I don't quite understand the logic for what is enabled on small vs headless.

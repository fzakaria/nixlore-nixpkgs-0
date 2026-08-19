From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp-nightly: init at 2026.07.04-unstable-2026-08-15
Date: Wed, 19 Aug 2026 02:41:05 +0000
Message-ID: <553155.c5336850391@nixpkgs.nixlore.dev>
In-Reply-To: <553155@nixpkgs.nixlore.dev>
References: <553155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553155#issuecomment-5336850391
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And about the YouTube breaking, in an upstream issue there is a recommendation to pass `--extractor-args youtube:player_client=web_embedded,web,tv`

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipeline: fix playback errors; overhaul build
Date: Fri, 12 Dec 2025 23:23:01 +0000
Message-ID: <470280.c3648488812@nixpkgs.nixlore.dev>
In-Reply-To: <470280@nixpkgs.nixlore.dev>
References: <470280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470280#issuecomment-3648488812
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The yt-dlp plugin issue may be because our yt-dlp is newer than the yt-dlp used in upstream's flatpak package. Otherwise, videos are able to be played back normally.

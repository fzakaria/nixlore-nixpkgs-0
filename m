From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.11.11 -> 12.0
Date: Tue, 08 Sep 2026 13:12:59 +0000
Message-ID: <561130.c5585695975@nixpkgs.nixlore.dev>
In-Reply-To: <561130@nixpkgs.nixlore.dev>
References: <561130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561130#issuecomment-5585695975
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR lacks the ffmpeg base version bump for `jellyfin-ffmpeg` that the [other PR](https://github.com/NixOS/nixpkgs/pull/561207) has, while the other PR lacks the release notes added here. The changes in both PRs otherwise look good, but I haven't built/tested the new version locally yet.

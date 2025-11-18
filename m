From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Tue, 18 Nov 2025 07:22:00 +0000
Message-ID: <460892.c3545845026@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3545845026
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @winterqt I am going ahead and merging this one as many people are waiting for it and you didn't react in the last 3 days. The solution I proposed is not horrible but also not perfect and as soon as upstream switches lock files or we support demo, the vendored lock file is going to be dropped but making yt-dlp less useful in that timeframe is not reasonable due everyone eagerly awaiting this update. If you have any further comments to improve this, please let me know and I am going to work them in.

Why did you not move the ytdl-ejs to by-name?

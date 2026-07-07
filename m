From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 25.07 -> 26.05
Date: Tue, 07 Jul 2026 03:28:13 +0000
Message-ID: <539113.c4899831423@nixpkgs.nixlore.dev>
In-Reply-To: <539113@nixpkgs.nixlore.dev>
References: <539113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539113#issuecomment-4899831423
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I have noticed that https://github.com/MediaArea/MediaInfo (org is linked from Mediainfo homepage) has source code for both mediainfo and mediainfo-gui. I think pulling mediainfo source from GitHub repo and mediainfo-gui is inheriting src and version from mediainfo will be nicer since currently we have version inconsistency between mediainfo(at 26.05) and mediainfo-gui(at 25.07).

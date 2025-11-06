From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: will be broken soon
Date: Thu, 06 Nov 2025 12:51:51 +0000
Message-ID: <455290.c3497129271@nixpkgs.nixlore.dev>
In-Reply-To: <455290@nixpkgs.nixlore.dev>
References: <455290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455290#issuecomment-3497129271
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 One’s success in downloading from YouTube (without being forced into yet-unsupported SABR formats) rather depends on how suspicious Google thinks you are and how new the videos you download are. (You’re likely to be more suspicious if you are outside North America and Western Europe, if you’re on IPv6, if you use things like NewPipe from the same network, if you have a channel-archiving cronjob of course, etc. Older videos are less likely to have been reencoded into a newer format.) Still, yt-dlp mostly works fine for the multitude of other sites it also supports, so does not qualify as broken I think.

From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Thu, 11 Sep 2025 22:11:27 +0000
Message-ID: <442115.c3282786835@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3282786835
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That error is not related to missing dependencies
> 
> `mutagen was not found`

The error you posted does not say mutagen was not found. It says the video is not MP4, so it is not USING mutagen.

> ```
> [EmbedThumbnail] mutagen: Adding thumbnail to "/home/user/video.m4a"
> WARNING: unable to embed using mutagen; not a MP4 file
> ```

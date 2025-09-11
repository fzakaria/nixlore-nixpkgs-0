From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Thu, 11 Sep 2025 21:12:37 +0000
Message-ID: <442115.c3282651427@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3282651427
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error on several videos
```
ERROR: Error opening input files: Invalid data found when processing input
[EmbedThumbnail] mutagen: Adding thumbnail to "/home/user/video.m4a"
WARNING: unable to embed using mutagen; not a MP4 file
[EmbedThumbnail] mutagen was not found. Falling back to AtomicParsley
[EmbedThumbnail] atomicparsley: Adding thumbnail to "/home/user/video.m4a"
WARNING: Unable to embed thumbnails using AtomicParsley; AtomicParsley error: bad mpeg4 file (ftyp atom missing or alignment error).
ERROR: 'streams'
```

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: Unable to find ffmpeg install directory
Date: Sun, 18 Oct 2026 08:31:26 +0000
Message-ID: <573042.c6247662920@nixpkgs.nixlore.dev>
In-Reply-To: <573042@nixpkgs.nixlore.dev>
References: <573042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573042#issuecomment-6247662920
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I do!

```ini
[application]
ffmpegLibsDir=/nix/store/b3vjqmgrkadsln0g0lvygavnznwrbbgs-ffmpeg-8.1.2-lib/lib
```

It is a left over from a time I tested a fix for https://github.com/NixOS/nixpkgs/issues/529852

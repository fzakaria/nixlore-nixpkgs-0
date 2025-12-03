From: "travisghansen" <travisghansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add whip muxer support to ffmpeg 8.0+ packages
Date: Wed, 03 Dec 2025 04:38:30 +0000
Message-ID: <467371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467371
X-GitHub-Login: travisghansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this only requires the following: `./configure --enable-muxer=whip --enable-libharfbuzz`

- https://ffmpeg.org/ffmpeg-formats.html#whip-1

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467371

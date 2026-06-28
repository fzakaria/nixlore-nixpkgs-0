From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_8: 8.1.1 -> 8.1.2
Date: Sun, 28 Jun 2026 11:51:14 +0000
Message-ID: <534374.c4825999653@nixpkgs.nixlore.dev>
In-Reply-To: <534374@nixpkgs.nixlore.dev>
References: <534374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534374#issuecomment-4825999653
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces an unresolved regression on loongarch64-linux: [upstream issue](https://code.ffmpeg.org/FFmpeg/FFmpeg/issues/23558) + [Debian Bug report](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1140564)

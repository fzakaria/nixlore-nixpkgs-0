From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: fetch patches from code.ffmpeg.org
Date: Thu, 12 Nov 2026 01:11:23 +0000
Message-ID: <586893.c6811395033@nixpkgs.nixlore.dev>
In-Reply-To: <586893@nixpkgs.nixlore.dev>
References: <586893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586893#issuecomment-6811395033
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream adjusted the Anubis rules in https://code.ffmpeg.org/FFmpeg/FFmpeg/issues/25948 so curl gets through again, and the existing gitweb URLs fetch with their original hashes. I'm gonna close this

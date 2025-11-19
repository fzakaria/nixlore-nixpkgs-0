From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslviewer: Force ffmpeg v7 as it fails to build with v8
Date: Wed, 19 Nov 2025 09:50:54 +0000
Message-ID: <463114.c3551805945@nixpkgs.nixlore.dev>
In-Reply-To: <463114@nixpkgs.nixlore.dev>
References: <463114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463114#issuecomment-3551805945
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine with ffmpeg 7, but what it fails to build with is ffmpeg 8, which is the ffmpeg version we recently updated too.

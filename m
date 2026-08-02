From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: don't clobber clang build with unwrapped compiler
Date: Sun, 02 Aug 2026 00:20:19 +0000
Message-ID: <537844.c5154158206@nixpkgs.nixlore.dev>
In-Reply-To: <537844@nixpkgs.nixlore.dev>
References: <537844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537844#issuecomment-5154158206
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also seems to have broken the build when building with cuda-nvcc (#548167)

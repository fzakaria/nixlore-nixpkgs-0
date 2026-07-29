From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Wed, 29 Jul 2026 11:13:07 +0000
Message-ID: <530702.c5116967787@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-5116967787
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3top1a crash in settings seems different. Please share your system’s GPU model(s), run blender with `--factory-startup` (to rule out any user config) and share the separate crash log file (blender should print the path, usually I think `/tmp/blender.crash.txt`).

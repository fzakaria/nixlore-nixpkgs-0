From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pianobar
Date: Sun, 16 Nov 2025 15:50:22 +0000
Message-ID: <462099.c3538891241@nixpkgs.nixlore.dev>
In-Reply-To: <462099@nixpkgs.nixlore.dev>
References: <462099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462099#issuecomment-3538891241
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many packages pinning ffmpeg_7. They will be removed when ffmpeg_7 is, until then pinning is an acceptable solution.

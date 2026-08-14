From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboard: fix build with ffmpeg 9
Date: Fri, 14 Aug 2026 06:33:39 +0000
Message-ID: <552497.c5290277512@nixpkgs.nixlore.dev>
In-Reply-To: <552497@nixpkgs.nixlore.dev>
References: <552497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552497#issuecomment-5290277512
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a comment in the issue linked https://github.com/OpenBoard-org/OpenBoard/issues/1519#issuecomment-5286686615 that says the dev branch contains an official patch possibly here https://github.com/OpenBoard-org/OpenBoard/blob/82ea870c953a89315f8c07ae09c623369a7e10cf/src/podcast/ffmpeg/UBFFmpegVideoEncoder.cpp#L459-L467
Maybe vendoring is not needed?

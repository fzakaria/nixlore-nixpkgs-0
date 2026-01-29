From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-video-amdgpu: fix 'undefined symbol: glamor_egl_init_textured_pixmap'
Date: Thu, 29 Jan 2026 16:55:53 +0000
Message-ID: <484928.r3723922907@nixpkgs.nixlore.dev>
In-Reply-To: <484928@nixpkgs.nixlore.dev>
References: <484928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484928#pullrequestreview-3723922907
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like this fixes the issue, can't test this myself but comments are in agreed that it now works, code changes also look good to me.

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>

From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: fix launch failure with EGL-only glew
Date: Wed, 15 Jul 2026 13:35:47 +0000
Message-ID: <539294.c4981187934@nixpkgs.nixlore.dev>
In-Reply-To: <539294@nixpkgs.nixlore.dev>
References: <539294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539294#issuecomment-4981187934
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Thanks for the review! I’m not entirely sure about this issue either. I noticed that several other packages were using the same approach as a workaround, so I followed the same pattern here.

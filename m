From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: All applications can't work with EGL since some update
Date: Sun, 24 Aug 2025 19:37:33 +0000
Message-ID: <436438.c3218327426@nixpkgs.nixlore.dev>
In-Reply-To: <436438@nixpkgs.nixlore.dev>
References: <436438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436438#issuecomment-3218327426
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's kind of what I expected, but also narrows down the range at least somewhat? You'd have to bisect into that staging merge though, which will take a while...

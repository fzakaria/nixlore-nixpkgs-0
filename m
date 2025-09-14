From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] love2d: add Darwin platform support
Date: Sun, 14 Sep 2025 01:35:36 +0000
Message-ID: <442769.c3289065185@nixpkgs.nixlore.dev>
In-Reply-To: <442769@nixpkgs.nixlore.dev>
References: <442769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442769#issuecomment-3289065185
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can ignore the failed builds of dependent packages on darwin. We should ask their respective maintainers to fix them. As for balatro, I think it may be because GitHub Actions were faulty because there is no build log. I will try building it on my own machine.

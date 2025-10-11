From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: joplin-desktop
Date: Sat, 11 Oct 2025 08:49:36 +0000
Message-ID: <450249.c3393076774@nixpkgs.nixlore.dev>
In-Reply-To: <450249@nixpkgs.nixlore.dev>
References: <450249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450249#issuecomment-3393076774
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to hydra it fails on darwin only. Can confirm that using clang_20 fixes the build.
(fyi, I didn't get pinged because you put the mention in a code block ^^')

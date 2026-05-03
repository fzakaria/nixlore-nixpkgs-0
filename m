From: "zhuher" <zhuher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Sun, 03 May 2026 18:02:57 +0000
Message-ID: <513610.c4366812056@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4366812056
X-GitHub-Login: zhuher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `# a = "text'`
> 
> [@zhuher](https://github.com/zhuher) this quote is off, which one is it supposed to be?

Indeed, my bad, should be double-quoted as per the imaginary default in this example. I'll edit the comment.

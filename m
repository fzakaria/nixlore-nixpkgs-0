From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: will be broken soon
Date: Thu, 06 Nov 2025 20:08:46 +0000
Message-ID: <455290.c3499206384@nixpkgs.nixlore.dev>
In-Reply-To: <455290@nixpkgs.nixlore.dev>
References: <455290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455290#issuecomment-3499206384
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's been broken for a while now, should it be marked `broken = true;` in the meantime?

No -- `yt-dlp` is still very useful for other sites beyond YouTube, and like mentioned above, it's pure luck if you are successful downloading from it or not.

---

Given the impending ejs stable release, I plan to get a PR up some time today or tomorrow that packages this.

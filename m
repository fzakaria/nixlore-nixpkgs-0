From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-chinese-addons: patch CLOUDPINYIN build flag
Date: Wed, 31 Dec 2025 11:15:10 +0000
Message-ID: <475084.c3702003227@nixpkgs.nixlore.dev>
In-Reply-To: <475084@nixpkgs.nixlore.dev>
References: <475084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475084#issuecomment-3702003227
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I just checked and that's true, thanks for the remark!~~

~~Prior to this PR I ran `git tag --contains 024fff9c8587ca2fb01905e9a25df838e7d99da2` in the upstream repo to see if the fix commit is contained in any tag, but it shows nothing. What am I missing here? Thanks.~~

I forgot to remove the patch after updating the package. The update package still doesn't contain the patch.

From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins.recycle-bin: init at 1.0.0
Date: Sun, 24 Aug 2025 18:51:56 +0000
Message-ID: <435142.c3218302174@nixpkgs.nixlore.dev>
In-Reply-To: <435142@nixpkgs.nixlore.dev>
References: <435142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435142#issuecomment-3218302174
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you fix the commits, please. maintainer entry as first commit, adding the program second. Also would fix the commit for adding the program to specify the actual version you're setting `1.0.0-unstable-2025-08-20`

I don't really know how to change the commit order without closing the PR and resubmitting. Also, I don't understand what you mean by " fix the commit for adding the program to specify the actual version." The backport label has been added for version 25.05 so this isn't only going into unstable, if that's what you mean. But if you're referring to the commit hash I used in the original commit that pointed to _master_, I changed it to the version 1.0.0 rev and hash on my third commit.

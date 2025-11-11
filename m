From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-lint: build_failure: outdated dependency - ansible-compat>=25.8.0 not satisfied by version 25.1.5
Date: Tue, 11 Nov 2025 14:46:34 +0000
Message-ID: <460422.c3517265449@nixpkgs.nixlore.dev>
In-Reply-To: <460422@nixpkgs.nixlore.dev>
References: <460422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460422#issuecomment-3517265449
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, seems like I missed something while happily instructing the bot to merge. Sorry for that! 😿 I'll be able to have a look in a few hours. If somebody else wants to take over and fix it in the meantime, feel free!

I was surprised that you were allowed to merge without anything trying to build the backported package, seems like something which would have been an easy catch for an auto-build system. Or maybe I am missing something

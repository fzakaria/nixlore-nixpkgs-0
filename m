From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Mon, 29 Sep 2025 09:24:09 +0000
Message-ID: <440513.c3345913714@nixpkgs.nixlore.dev>
In-Reply-To: <440513@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#issuecomment-3345913714
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using the package and service for an internal Wiki (only localhost) for some weeks now. I just updated to 2.14.1 from this branch and did an edit.

Everything works for me, I found no issues so far. I did not do a super detailed test and I'm also new to otterwiki, so no power user.

I also had a brief look at the code but for most of it, I don't know the involved software and how to configure it, so I can't say anything there.

I really like the idea of having the gunicorn module. Would it make sense to ping some maintainers of modules using gunicorn, so they can have a look and approve/merge this PR?

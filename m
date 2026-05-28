From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Thu, 28 May 2026 14:03:01 +0000
Message-ID: <525192.c4564794212@nixpkgs.nixlore.dev>
In-Reply-To: <525192@nixpkgs.nixlore.dev>
References: <525192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525192#issuecomment-4564794212
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to check, you have built them from this staging branch? I just can't run the builds myself now to check, but if everything builds on your machine this PR should be good. We branched off so recently that the diff applies sanely, so if it builds, I'm happy.

All of the packages I tested build successfully, so should be safe to merge.

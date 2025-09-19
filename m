From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.16.4 -> 0.17.2
Date: Fri, 19 Sep 2025 07:11:15 +0000
Message-ID: <444233.c3310937205@nixpkgs.nixlore.dev>
In-Reply-To: <444233@nixpkgs.nixlore.dev>
References: <444233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444233#issuecomment-3310937205
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like r_ryantm happend to run the update script just as a new tag got pushed, but before a release was actually announced "publicly".

Upstream are usually careful to announce their releases once they've done some basic QA; that's often how we end up "skipping" to seemingly arbitrary patch versions.

Let's not _rush_ to merge this until upstream has had a chance to do their usual announcement.

From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-backup: add backupAllExcept option
Date: Wed, 03 Sep 2025 06:42:57 +0000
Message-ID: <437170.r3179157280@nixpkgs.nixlore.dev>
In-Reply-To: <437170@nixpkgs.nixlore.dev>
References: <437170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437170#pullrequestreview-3179157280
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am debating if we should add this or just delegate this to a manual/wiki page.

`backupAllExcept` sounds suspiciously similar to `backupAll`, but they use different tools to do the job. I don't really have a better name for this.

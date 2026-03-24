From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 259.5 -> 260.1
Date: Tue, 24 Mar 2026 22:20:04 +0000
Message-ID: <501049.c4121780174@nixpkgs.nixlore.dev>
In-Reply-To: <501049@nixpkgs.nixlore.dev>
References: <501049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501049#issuecomment-4121780174
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then we don't have to change all these code paths all over the repo.

As a reviewer I preferred the changes over the repo, since it's easier to review if `getty@` isn't an alias.

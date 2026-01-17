From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncps: fails, db migration path since v0.5.2 -> v0.6.0 (PR #477912)
Date: Sat, 17 Jan 2026 06:51:27 +0000
Message-ID: <480598.c3762810775@nixpkgs.nixlore.dev>
In-Reply-To: <480598@nixpkgs.nixlore.dev>
References: <480598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480598#issuecomment-3762810775
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I just need to introduce the --cache-lock-backend flag before I get it merged so I don't have to work on deprecating some other stuff. I'll work on that now and get it merged ASAP.

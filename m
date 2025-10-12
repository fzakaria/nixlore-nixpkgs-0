From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: add apparmor paths for new go runtime
Date: Sun, 12 Oct 2025 18:53:01 +0000
Message-ID: <444413.c3395224165@nixpkgs.nixlore.dev>
In-Reply-To: <444413@nixpkgs.nixlore.dev>
References: <444413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444413#issuecomment-3395224165
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has accepted the change and picked it to the [apparmor-4.1 branch](https://gitlab.com/apparmor/apparmor/-/commits/apparmor-4.1). But there is no new release yet.

If there is no new apparmor release until "zero hydra failure" starts, I propose we just merge this PR as is.

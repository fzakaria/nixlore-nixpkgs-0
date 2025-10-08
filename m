From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon/granite7: update to 7.7.0
Date: Wed, 08 Oct 2025 17:01:07 +0000
Message-ID: <449974.c3382462759@nixpkgs.nixlore.dev>
In-Reply-To: <449974@nixpkgs.nixlore.dev>
References: <449974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449974#issuecomment-3382462759
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already done in https://github.com/NixOS/nixpkgs/pull/447636, so yeah if you look at the [diff of this PR](https://github.com/NixOS/nixpkgs/pull/449974/files) you will find neither version (line 23) nor sha256 (line 34) are touched... :joy:

> if I wanted to join a specific NixOS team (like Pantheon or GNOME) what would I need to do

Add yourself to [team-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix) and that's all I guess. If you are looking for tasks to do our recent focus is [GNOME 49](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+GNOME+49+in%3Atitle), most of the todos are tracked at [this board](https://github.com/orgs/NixOS/projects/101/views/1).

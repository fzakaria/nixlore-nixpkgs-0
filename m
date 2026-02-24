From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.2.9 -> 2026.2.17
Date: Tue, 24 Feb 2026 13:50:55 +0000
Message-ID: <492747.r3848052745@nixpkgs.nixlore.dev>
In-Reply-To: <492747@nixpkgs.nixlore.dev>
References: <492747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492747#pullrequestreview-3848052745
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you need to adjust the commit.

First: it should start with `mise`. See that even CI was triggered for app named `update` because of the current commit.

Second: the commit should contain versions.

tl;dr commit message should be: `mise: 2026.2.9 -> 2026.2.17`

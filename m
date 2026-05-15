From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: replace `replace` with `sed`
Date: Fri, 15 May 2026 18:10:24 +0000
Message-ID: <519764.r4300298616@nixpkgs.nixlore.dev>
In-Reply-To: <519764@nixpkgs.nixlore.dev>
References: <519764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519764#pullrequestreview-4300298616
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As this is a channel blocker and it works for now, I'm going to merge this. We're also using `sed` at another place inside the drv. We can improve this later.

Reviewed-by: leona-ya <leona-ya@users.noreply.github.com>

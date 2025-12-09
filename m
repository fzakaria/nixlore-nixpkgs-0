From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix missing rename
Date: Tue, 09 Dec 2025 08:47:15 +0000
Message-ID: <469232.c3631057472@nixpkgs.nixlore.dev>
In-Reply-To: <469232@nixpkgs.nixlore.dev>
References: <469232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469232#issuecomment-3631057472
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: attribute 'x86_64-linux' missing
> ```

Why does this not get caught by CI? That's really something our CI should catch! Need to look into that.

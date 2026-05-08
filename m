From: "enzuru" <enzuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: fix greeter
Date: Fri, 08 May 2026 05:10:39 +0000
Message-ID: <517777.c4403513713@nixpkgs.nixlore.dev>
In-Reply-To: <517777@nixpkgs.nixlore.dev>
References: <517777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517777#issuecomment-4403513713
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @qweered I committed your change, fixed a syntax issue, and linted it.

I realized BTW my local build of GNOME 50 was cached from a previous PR, and was *not* rebased on staging. I am doing that right now. I may need to re-test everything tomorrow as I need to go to sleep soon.

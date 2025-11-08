From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud-notify_push: automatically install notify_push nextcloud app
Date: Sat, 08 Nov 2025 23:30:45 +0000
Message-ID: <451501.c3507150974@nixpkgs.nixlore.dev>
In-Reply-To: <451501@nixpkgs.nixlore.dev>
References: <451501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451501#issuecomment-3507150974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought NixOS-managed and non-NixOS-managed apps can be installed side by side.
I guess the issue is if people installed notify_push via the web interface?
We should definitely add a release notes entry if this is breaking.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-notify_push: make extraApps.notify_push overridable
Date: Sat, 25 Oct 2025 11:01:33 +0000
Message-ID: <455437.c3446558515@nixpkgs.nixlore.dev>
In-Reply-To: <455437@nixpkgs.nixlore.dev>
References: <455437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455437#issuecomment-3446558515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want people to remove their custom notify_push apps to make sure they match with the daemon as the app otherwise doesn't work properly. With this we would hide this.

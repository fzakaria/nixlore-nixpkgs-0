From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] hyprshell: update version and wrap program
Date: Fri, 26 Sep 2025 07:36:20 +0000
Message-ID: <445042.c3337166099@nixpkgs.nixlore.dev>
In-Reply-To: <445042@nixpkgs.nixlore.dev>
References: <445042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445042#issuecomment-3337166099
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess since it's 4.6.4 on master already, you could update your branch and then update hyprshell from 4.6.4->4.7.0 with the other added changes?
Otherwise you could just update the branch and then only make a commit to fix the package

Just so that in the commit history it doesn't say 4.6.0->4.6.4 twice

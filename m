From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: 3.0.20 -> 4.0.2
Date: Fri, 05 Jun 2026 16:15:52 +0000
Message-ID: <527664.c4633432242@nixpkgs.nixlore.dev>
In-Reply-To: <527664@nixpkgs.nixlore.dev>
References: <527664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527664#issuecomment-4633432242
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure who "you" is in this case, but assuming I am meant... if that is the case, we should re-introduce libical 3.0.x as `libical_3` and make use of that for packages that do not work with 4 :thinking:

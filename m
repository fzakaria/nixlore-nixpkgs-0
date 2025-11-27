From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: prevent start when rebuilding system
Date: Thu, 27 Nov 2025 15:15:26 +0000
Message-ID: <456963.c3586397588@nixpkgs.nixlore.dev>
In-Reply-To: <456963@nixpkgs.nixlore.dev>
References: <456963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456963#issuecomment-3586397588
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we fix this differently? I also would not want to run the backup when switching but I would like to still manual start it, eg when fixing intermediate issues.

Hi,

Yes, I think there are other solutions; I will give it some thought.
I had considered this approach because it's a minimally invasive solution and I have already implemented it for critical services.
However, I can understand that this may be a concern for you.

Best Regards.

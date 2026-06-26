From: "sspeaks" <sspeaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: fix indefinite build hang during electron packaging
Date: Fri, 26 Jun 2026 23:21:56 +0000
Message-ID: <535845.c4814059407@nixpkgs.nixlore.dev>
In-Reply-To: <535845@nixpkgs.nixlore.dev>
References: <535845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535845#issuecomment-4814059407
X-GitHub-Login: sspeaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I'm unsure about is if I should try to upstream somehow to other impacted electron packages.

But I'm satisfied with this fix I guess and we can just remove it when the nodejs issue is fixed

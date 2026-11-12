From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kronosnet: fix hash
Date: Thu, 12 Nov 2026 21:02:52 +0000
Message-ID: <587225.c6835864531@nixpkgs.nixlore.dev>
In-Reply-To: <587225@nixpkgs.nixlore.dev>
References: <587225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587225#issuecomment-6835864531
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it turns out that the issue has been known for a while and this is the solution for now

You can delete/overwrite the file affected in postFetch.

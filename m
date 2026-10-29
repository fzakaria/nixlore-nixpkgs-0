From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] uv: use only the system CA store
Date: Thu, 29 Oct 2026 11:05:23 +0000
Message-ID: <579622.c6494965339@nixpkgs.nixlore.dev>
In-Reply-To: <579622@nixpkgs.nixlore.dev>
References: <579622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579622#issuecomment-6494965339
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then let's revert the backport and find a suitable solution for 26.05.
I think we should keep the proper fix that we currently have on master.

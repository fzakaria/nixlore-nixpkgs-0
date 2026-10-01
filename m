From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple issues in Ceph<20.2.4
Date: Thu, 01 Oct 2026 12:53:43 +0000
Message-ID: <560235.c5931888128@nixpkgs.nixlore.dev>
In-Reply-To: <560235@nixpkgs.nixlore.dev>
References: <560235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560235#issuecomment-5931888128
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> isn't there an issue with the gcc16

Needs some context: Where do you see that, where does that `.drv` come from, is it on Hydra or a custom build that somehow pulls in a GCC that Ceph doesn't like?

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.kvmgt: module docstrings don't specify what to set on the host & the guest
Date: Wed, 06 May 2026 05:03:51 +0000
Message-ID: <516891.c4385266913@nixpkgs.nixlore.dev>
In-Reply-To: <516891@nixpkgs.nixlore.dev>
References: <516891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516891#issuecomment-4385266913
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely a host thing. If it works, it should create new PCI devices that than have give to your hypervisor. I don't think I have hardware capable for that.

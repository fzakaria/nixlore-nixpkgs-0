From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: add missing nvrtc runtime dependency
Date: Wed, 17 Dec 2025 01:03:33 +0000
Message-ID: <471394.c3663110579@nixpkgs.nixlore.dev>
In-Reply-To: <471394@nixpkgs.nixlore.dev>
References: <471394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471394#issuecomment-3663110579
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah you're right. huh. I'm even more confused now.
> i can confirm the change does solve my issue, and my repro script from the linked issue passes after this change.

Cool... could you gist the fixed version's LD_DEBUG=libs log too?

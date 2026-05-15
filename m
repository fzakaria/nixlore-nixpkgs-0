From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 51.1 -> 52.0
Date: Fri, 15 May 2026 14:05:48 +0000
Message-ID: <520434.c4460432838@nixpkgs.nixlore.dev>
In-Reply-To: <520434@nixpkgs.nixlore.dev>
References: <520434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520434#issuecomment-4460432838
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's true.  Unless somebody wants to backport the vulnerability fix I suppose we ought to backport this update, especially since I don't think there have been any breaking changes in this interval, just a deprecation.  But whether we should routinely do it is another question.

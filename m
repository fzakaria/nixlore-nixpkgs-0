From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookorbit: 3.5.0 -> 3.6.0
Date: Thu, 29 Oct 2026 14:29:04 +0000
Message-ID: <580033.c6499428369@nixpkgs.nixlore.dev>
In-Reply-To: <580033@nixpkgs.nixlore.dev>
References: <580033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580033#issuecomment-6499428369
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now been using the new version for the last day or so and have not discoverd any regressions.
The new read-aloud-worker is also working as intended. There is currently no module for its configuration, this will follow in an additional PR as soon as this one is finished, including additional tests for the worker service.

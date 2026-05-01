From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher-unwrapped: 0.6.19 -> 0.6.20
Date: Fri, 01 May 2026 22:50:07 +0000
Message-ID: <512905.c4362028174@nixpkgs.nixlore.dev>
In-Reply-To: <512905@nixpkgs.nixlore.dev>
References: <512905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512905#issuecomment-4362028174
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the commit is merged into the `v3` branch, and yarn does not read the lock at eval time, so there is no IFD. :+1:

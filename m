From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [backport 26.05] rocketchat-desktop: 4.19.0 -> 4.19.3
Date: Thu, 12 Nov 2026 08:24:20 +0000
Message-ID: <585475.c6818592504@nixpkgs.nixlore.dev>
In-Reply-To: <585475@nixpkgs.nixlore.dev>
References: <585475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585475#issuecomment-6818592504
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contents are different because of the differing yarn berry versions resulting in a different postFetch.

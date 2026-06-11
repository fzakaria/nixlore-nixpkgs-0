From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-26.05] zenoh: 1.4.0 -> 1.9.0
Date: Thu, 11 Jun 2026 07:22:06 +0000
Message-ID: <530057.c4678154681@nixpkgs.nixlore.dev>
In-Reply-To: <530057@nixpkgs.nixlore.dev>
References: <530057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530057#issuecomment-4678154681
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test zenohd
@ofborg build pyhton3Packages.zenoh
@ofborg build zenohc

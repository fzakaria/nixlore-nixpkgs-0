From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas-reference: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 20:11:57 +0000
Message-ID: <452693.c3412674606@nixpkgs.nixlore.dev>
In-Reply-To: <452693@nixpkgs.nixlore.dev>
References: <452693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452693#issuecomment-3412674606
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @markuskowa Small tip for next cmake4 related pr: try to see if it would be possible to bump higher than cmake 3.5, because having 3.10+ would be preferable and keep packages working for longer 😄

I do not think this is super relevant. These patches will disappear hopefully soon with upstream upgrades. 
I rather get fixes merged quickly than spending a lot of time on minor review comments.

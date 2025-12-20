From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix cygwin build
Date: Sat, 20 Dec 2025 19:49:21 +0000
Message-ID: <472755.c3678066956@nixpkgs.nixlore.dev>
In-Reply-To: <472755@nixpkgs.nixlore.dev>
References: <472755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472755#issuecomment-3678066956
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I should note that this does _not_ build for cygwin on its own, but it does when merged with staging.  Since it doesn't affect other platforms, I thought sending it to master might avoid having to wait another staging cycle for everything to build in master.

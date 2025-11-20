From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ansible-compat: 25.1.5 -> 25.8.1
Date: Thu, 20 Nov 2025 21:59:40 +0000
Message-ID: <460755.c3560227086@nixpkgs.nixlore.dev>
In-Reply-To: <460755@nixpkgs.nixlore.dev>
References: <460755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460755#issuecomment-3560227086
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR looks green and is needed to fix `ansible-lint` which is currently broken in 25.05 stable.
Can someone clarify what needs to be done to unblock this?

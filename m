From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Fri, 10 Oct 2025 17:41:12 +0000
Message-ID: <449871.r3324994467@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#pullrequestreview-3324994467
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

"CMAKE_POLICY_VERSION_MINIMUM" should be set to 3.10 as suggested in the Tracker issue.

And patches are preferred over cmake flags, but I am fine with both.

Those aren't blockers for me.
Everything else looks good to me.

Reviewed-by: SchweGELBin <SchweGELBin@users.noreply.github.com>

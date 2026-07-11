From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simplenote: init at version 2.27.1
Date: Sat, 11 Jul 2026 14:13:41 +0000
Message-ID: <487039.c4946604441@nixpkgs.nixlore.dev>
In-Reply-To: <487039@nixpkgs.nixlore.dev>
References: <487039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487039#issuecomment-4946604441
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked on the Matrix chat, nobody knew. I think it would need a fix in the appimage build tools (certainly out of scope for this PR).

With this particular failure, it is also possible to merge the PR as-is. It won't break CI on master.

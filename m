From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailcat: init at 0.3.0
Date: Thu, 27 Aug 2026 09:35:05 +0000
Message-ID: <556808.c5437138295@nixpkgs.nixlore.dev>
In-Reply-To: <556808@nixpkgs.nixlore.dev>
References: <556808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556808#issuecomment-5437138295
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NyCodeGHG yes - builds fine with `env.CGO_ENABLED = "0"`, the binary comes out fully static and works. Added and squashed into the init commit.

(reply drafted with Claude Code (claude-fable-5))

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: make `separateDebugInfo` work without broken symlinks
Date: Sat, 30 Aug 2025 13:15:01 +0000
Message-ID: <438291.c3239257506@nixpkgs.nixlore.dev>
In-Reply-To: <438291@nixpkgs.nixlore.dev>
References: <438291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438291#issuecomment-3239257506
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we maybe fix the hook ordering so this doesn't have to happen?

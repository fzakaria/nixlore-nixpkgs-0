From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Tue, 11 Aug 2026 14:30:07 +0000
Message-ID: <543307.c5254534575@nixpkgs.nixlore.dev>
In-Reply-To: <543307@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#issuecomment-5254534575
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it is necessary to block this until we have the test dependencies available. I have run the tests locally on x86_64 with those patched in and they work fine.
I can create a separate PR to enable the tests once the two PRs have been merged.

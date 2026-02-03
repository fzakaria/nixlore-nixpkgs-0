From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Fix ignore-missing for dlopen with multiple sonames
Date: Tue, 03 Feb 2026 08:07:54 +0000
Message-ID: <485011.c3839740017@nixpkgs.nixlore.dev>
In-Reply-To: <485011@nixpkgs.nixlore.dev>
References: <485011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485011#issuecomment-3839740017
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've rebased the branch and updated everything for the new logging functionality and the main comments. I still need to add tests and verify everything's working locally again, but that should at least solve the merge conflicts. I'll work on figuring out the test cases next.

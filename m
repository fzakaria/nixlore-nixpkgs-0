From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] by-name-overlay: use lib.flip to memoise {} being passed
Date: Tue, 03 Nov 2026 18:51:57 +0000
Message-ID: <522750.c6612679075@nixpkgs.nixlore.dev>
In-Reply-To: <522750@nixpkgs.nixlore.dev>
References: <522750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522750#issuecomment-6612679075
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported this so that I could backport #546052 cleanly.

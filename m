From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rassumfrassum: init at 0.3.3
Date: Mon, 12 Jan 2026 10:40:12 +0000
Message-ID: <470255.c3737896327@nixpkgs.nixlore.dev>
In-Reply-To: <470255@nixpkgs.nixlore.dev>
References: <470255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470255#issuecomment-3737896327
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sandbox-related, it's just that the test timeout is hard-coded and way too small (6 secs iirc).   This should be fixed upstream and I hope to get around to opening an upstream PR eventually; would be happy if somebody beats me to it. :)

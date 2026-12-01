From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-plistbuddy: support build dir v2 (default with Cargo 1.100)
Date: Tue, 01 Dec 2026 01:30:05 +0000
Message-ID: <595651.r6123573755@nixpkgs.nixlore.dev>
In-Reply-To: <595651@nixpkgs.nixlore.dev>
References: <595651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595651#pullrequestreview-6123573755
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested on top of rust 1.100.1, indeed fails before and fixes with this. patch also looks good, matches many of the other 1.100 fixes we've looked at and code makes sense.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beeper: 4.3.0 -> 4.3.20, harden update disabling
Date: Fri, 14 Aug 2026 08:51:15 +0000
Message-ID: <550954.r4935584342@nixpkgs.nixlore.dev>
In-Reply-To: <550954@nixpkgs.nixlore.dev>
References: <550954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550954#pullrequestreview-4935584342
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good, I tested it on 4.3.0 where I got no auto update, and now the "Download update" button does nothing instead of telling the user that the update failed, I also tested 4.3.20 on HEAD, binary works.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>

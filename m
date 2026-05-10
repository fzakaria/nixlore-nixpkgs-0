From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings.concatLines: call concatStringsSep directly v2
Date: Sun, 10 May 2026 13:14:11 +0000
Message-ID: <514515.r4259403242@nixpkgs.nixlore.dev>
In-Reply-To: <514515@nixpkgs.nixlore.dev>
References: <514515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514515#pullrequestreview-4259403242
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested performance. Seems almost negligible. Still merging in case downstream project make extensive use of it.

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>

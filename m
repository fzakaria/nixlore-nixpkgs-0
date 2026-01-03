From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update furtherance and add update script
Date: Sat, 03 Jan 2026 13:55:00 +0000
Message-ID: <476266.c3707070691@nixpkgs.nixlore.dev>
In-Reply-To: <476266@nixpkgs.nixlore.dev>
References: <476266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476266#issuecomment-3707070691
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed as duplicate of #476458 

There seem to be no need to add `passthru.updateScript` as it already runs for all packages, and the default option work

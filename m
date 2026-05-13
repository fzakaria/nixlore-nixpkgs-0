From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crash: init at 9.0.3
Date: Wed, 13 May 2026 19:15:41 +0000
Message-ID: <507180.rc3236843746@nixpkgs.nixlore.dev>
In-Reply-To: <507180.rc3222941029@nixpkgs.nixlore.dev>
References: <507180@nixpkgs.nixlore.dev> <507180.rc3222941029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507180#discussion_r3236843746
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash/crash-replace-hardcoded-paths.patch b/pkgs/by-name/cr/crash/crash-replace-hardcoded-paths.patch

At the end of the day you're the maintainer, not me, so I'll let you make the judgement call. But I do think vendoring large patches that are not going to be upstreamed is generally discouraged in nixpkgs.

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-workbench: 8.0.46 -> 8.0.47
Date: Thu, 10 Dec 2026 16:15:10 +0000
Message-ID: <598000.r6283718521@nixpkgs.nixlore.dev>
In-Reply-To: <598000@nixpkgs.nixlore.dev>
References: <598000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598000#pullrequestreview-6283718521
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Indeed, the admin thing was broken.

I have not tried whether the locale thing is actually broken or not, but I trust you on your fix.
This is probably going away anyways on the unstable branch, since they have migrated to using Electron (sigh...)

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>

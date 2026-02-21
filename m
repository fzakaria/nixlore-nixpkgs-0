From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud33, nextcloud33Packages: init at 33.0.0; nextcloud31*: drop
Date: Sat, 21 Feb 2026 16:13:18 +0000
Message-ID: <492137.c3939032027@nixpkgs.nixlore.dev>
In-Reply-To: <492137@nixpkgs.nixlore.dev>
References: <492137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492137#issuecomment-3939032027
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@provokateurin we have to mark nc31 as insecure anyways and we cannot backport the change of defaults to 25.11, so all good, no?

@onny I fixed release-notes and updated the nc docs. Pushed in the latest commit to your branch.

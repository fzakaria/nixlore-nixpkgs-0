From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Tue, 05 May 2026 13:52:19 +0000
Message-ID: <513691.r4228583310@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#pullrequestreview-4228583310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is very big, we could split out the switch to KF6 commits and updates, to make it easier to merge now and to also avoid the breaking changes.

I would recommend to expand KF5 dependencies in the aliases. I would not expect everyone to understand it. Maybe `KF5 (KDE Framework 5)`?

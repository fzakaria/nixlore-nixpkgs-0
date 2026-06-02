From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.molecule-plugins: 23.5.3 -> 25.8.12, fetch from github
Date: Tue, 02 Jun 2026 14:55:10 +0000
Message-ID: <527166.c4603665435@nixpkgs.nixlore.dev>
In-Reply-To: <527166@nixpkgs.nixlore.dev>
References: <527166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527166#issuecomment-4603665435
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, the latest release notes say they're switching to calver (which looks odd given the format and the previous release being 23.x, but w/e), and no breaking changes are mentioned, so this would even be acceptable to backport despite the """major""" version bump

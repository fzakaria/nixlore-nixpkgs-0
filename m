From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pond: init at 0-unstable-2025-01-03
Date: Sat, 05 Sep 2026 20:17:53 +0000
Message-ID: <560094.r5122830737@nixpkgs.nixlore.dev>
In-Reply-To: <560094@nixpkgs.nixlore.dev>
References: <560094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560094#pullrequestreview-5122830737
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some notes, even on the things I asked to change, lmk if you have reasons to keep them this way too is fine. Only thing that's especially blocking to me are the runHooks, since otherwise we don't run all the usual phases

From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: load a potential system wide git config file
Date: Tue, 17 Nov 2026 09:52:11 +0000
Message-ID: <579716.r5936245528@nixpkgs.nixlore.dev>
In-Reply-To: <579716@nixpkgs.nixlore.dev>
References: <579716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579716#pullrequestreview-5936245528
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Change looks good to me, but I think this is a breaking change that needs to be documented in the release notes.

IMO, ideally the commit message would also mention that it fixes #93784, but I don't think that's a blocker.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3: 3.6 -> 3.6.2
Date: Mon, 19 Jan 2026 17:00:40 +0000
Message-ID: <480915.r3679012802@nixpkgs.nixlore.dev>
In-Reply-To: <480915@nixpkgs.nixlore.dev>
References: <480915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480915#pullrequestreview-3679012802
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

All looks good except I'd prefer the `patchdir` change removed until we can discuss that update script with a maintainer.  There are other problems with the update script, and I don't think it's necessary to deal with in this PR.

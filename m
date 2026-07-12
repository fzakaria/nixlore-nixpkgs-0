From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: remove inactive maintainer
Date: Sun, 12 Jul 2026 14:53:37 +0000
Message-ID: <541032.r4680243706@nixpkgs.nixlore.dev>
In-Reply-To: <541032@nixpkgs.nixlore.dev>
References: <541032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541032#pullrequestreview-4680243706
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please flip commits for atomic history. We'd get an eval error if maintainer entry is gone before the reference is removed.

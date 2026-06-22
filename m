From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Mon, 22 Jun 2026 10:20:45 +0000
Message-ID: <533825.r4543139326@nixpkgs.nixlore.dev>
In-Reply-To: <533825@nixpkgs.nixlore.dev>
References: <533825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533825#pullrequestreview-4543139326
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~~With a private chat with linj, I prefer his fix for macos by introducing xcbuild into dependencies.~~

For this PR, you checked `automation/AI policy`, but your commit doesn't follow its guide. Where is your `Assisted-by:` in commit message? I assume you never review the changes and read the guide carefully. You also doesn't follow the resolved changes from original PR as well, such as the indentation.

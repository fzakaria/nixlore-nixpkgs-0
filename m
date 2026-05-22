From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: resolve pypi.org and related redirects
Date: Fri, 22 May 2026 23:15:52 +0000
Message-ID: <523187.r4349239710@nixpkgs.nixlore.dev>
In-Reply-To: <523187@nixpkgs.nixlore.dev>
References: <523187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523187#pullrequestreview-4349239710
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good idea, note the pypi urls takes a trailing slash, which also cause a redirect when not present 👀

From: "lucaato" <lucaato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setuptools-git-versioning: fix package version
Date: Mon, 04 Aug 2025 11:06:27 +0000
Message-ID: <430881.c3150142661@nixpkgs.nixlore.dev>
In-Reply-To: <430881@nixpkgs.nixlore.dev>
References: <430881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430881#issuecomment-3150142661
X-GitHub-Login: lucaato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it work if instead of pulling the release from git we used the `fetchPypi` fetcher ? Is that a desirable solution ?

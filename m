From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchgit.withGitConfig: fix build
Date: Mon, 02 Mar 2026 17:43:24 +0000
Message-ID: <495684.r3877707798@nixpkgs.nixlore.dev>
In-Reply-To: <495684@nixpkgs.nixlore.dev>
References: <495684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495684#pullrequestreview-3877707798
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don’t think we need to test `config.gitConfig` here specifically, so this approach looks good to me.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>

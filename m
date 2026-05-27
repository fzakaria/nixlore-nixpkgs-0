From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.14.1 -> 4.18.0
Date: Wed, 27 May 2026 10:10:20 +0000
Message-ID: <524710.r4371501481@nixpkgs.nixlore.dev>
In-Reply-To: <524710@nixpkgs.nixlore.dev>
References: <524710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524710#pullrequestreview-4371501481
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

They bumped `__metadata.version` again... https://github.com/yarnpkg/berry/pull/7135/changes#diff-51e4f558fae534656963876761c95b83b6ef5da5103c4adef6768219ed76c2deR5

We will need to update the patches as we update yarn again. See https://github.com/NixOS/nixpkgs/pull/513745

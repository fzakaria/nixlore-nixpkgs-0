From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restate: use cargoLock instead of cargoHash
Date: Fri, 29 May 2026 13:10:16 +0000
Message-ID: <525262.r4389782503@nixpkgs.nixlore.dev>
In-Reply-To: <525262@nixpkgs.nixlore.dev>
References: <525262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525262#pullrequestreview-4389782503
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really don't want huge vendored lockfiles if possible.

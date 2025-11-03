From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobweb-cli: init at 0.9.21
Date: Mon, 03 Nov 2025 18:09:40 +0000
Message-ID: <452229.r3412261486@nixpkgs.nixlore.dev>
In-Reply-To: <452229@nixpkgs.nixlore.dev>
References: <452229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452229#pullrequestreview-3412261486
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the commits are still a bit messed up, the first one wrongly formats all of `maintainers-list.nix` and the second one re-formats it correctly. The first commit should only add you as a maintainer, the second one shouldn't touch the file at all.

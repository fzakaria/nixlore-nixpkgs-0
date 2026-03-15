From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Sun, 15 Mar 2026 15:57:45 +0000
Message-ID: <498543.c4063279089@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#issuecomment-4063279089
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in the last force-push:

- restored the mention of `rad-system` in the documentation of `services.radicle.enable` (I must have eaten it in one of the rebases)
- removed "Make sure to not include a comment if your key comes with a comment." from the documentation of `service.radicle.publicKey` (I noticed mine does have a comment and works just fine)
- removed links to the rust documentation

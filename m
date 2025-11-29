From: "pengwius" <pengwius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Sat, 29 Nov 2025 20:12:40 +0000
Message-ID: <459764.c3591911543@nixpkgs.nixlore.dev>
In-Reply-To: <459764@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#issuecomment-3591911543
X-GitHub-Login: pengwius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's reasonable to use your branch instead of upstream, because your branch is not as popular as upstream, which means your new features will not get enough feedback, including various features you may add later. This doesn't work, otherwise we could fork anything and add all kinds of features to these forks, and immediately ask Nixpkgs to include it. We have a rough judgment on the popularity of newly added packages, but your branch cannot be said to be the same as the original branch, while if you think the original branch is inactive, you should not try to add it.

I’ll try to contact the upstream owner directly and ask them to merge my PR. If that doesn’t work what then? I can switch it to the upstream, but then this package will miss a key feature for me and other people using this tool.

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Sat, 29 Nov 2025 15:11:08 +0000
Message-ID: <459764.c3591741203@nixpkgs.nixlore.dev>
In-Reply-To: <459764@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#issuecomment-3591741203
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yzhou216 hi, is there anything else I need to do to get this PR merged?

I don't think it's reasonable to use your branch instead of upstream, because your branch is not as popular as upstream, which means your new features will not get enough feedback, including various features you may add later. This doesn't work, otherwise we could fork anything and add all kinds of features to these forks, and immediately ask Nixpkgs to include it. We have a rough judgment on the popularity of newly added packages, but your branch cannot be said to be the same as the original branch, while if you think the original branch is inactive, you should not try to add it.

From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip-term: fix meta.changelog.url
Date: Sun, 11 Oct 2026 01:48:25 +0000
Message-ID: <516547.c6104336745@nixpkgs.nixlore.dev>
In-Reply-To: <516547@nixpkgs.nixlore.dev>
References: <516547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516547#issuecomment-6104336745
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > You mean make it point to an incorrect URL rather one that 404s?

No, I meant what I said. The link in the PR is: https://github.com/zulip/zulip-terminal/releases/tag/0.7.0 which does not 404 for me at the moment.

Edit: Sorry, I misread what you said. Yes, I did mean make it point to the latest changelog in place of a URL that 404s. They are not cutting new releases but we're following the main branch. I didn't know what the right procedure here was.

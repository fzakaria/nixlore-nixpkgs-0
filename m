From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop gm6k
Date: Sun, 21 Sep 2025 22:52:21 +0000
Message-ID: <439407.c3316317298@nixpkgs.nixlore.dev>
In-Reply-To: <439407@nixpkgs.nixlore.dev>
References: <439407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439407#issuecomment-3316317298
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's exciting to see that PRs get merged way faster than in the documented 7 days, within a few hours, thereby effectively preventing affected maintainers from reviewing.

I understand it's important for you to quickly remove people who get in the way. Still, I would propose not pushing inaccurate information into the commit history, even more if it the inaccurate information relates to a natural person.

In this case, it was repeatedly stated that the concern about having the GitHub handle added to the maintainer entry is related to ensuring reliable maintainer communication. GitHub based notifications have been unreliable every now and then, and it has even been shown that GitHub based communication can be deliberately hindered by other users. To ensure that the maintainer can be reached _reliably_, providing only contact details where reliability can be ensured seems to be the only effective way, since adding less reliably channels (like a GitHub handle) can lead to situations where people actually use them, resulting in a bad user experience because they think they cannot reach the maintainer.

The data privacy regulations present in various jurisdictions might be the most promising way for maintainers to defend their right to provide the most reliably communication channel. Still, it's inaccurate to claim unexplained "privacy concerns", and doing so can result in misunderstandings.

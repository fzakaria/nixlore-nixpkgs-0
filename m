From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beszel
Date: Wed, 04 Nov 2026 23:56:20 +0000
Message-ID: <583287.c6645575285@nixpkgs.nixlore.dev>
In-Reply-To: <583287@nixpkgs.nixlore.dev>
References: <583287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583287#issuecomment-6645575285
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! And I should have done a nixpkgs review before merging it... I thought just because I tested it on my linux machines for a few days prior that it was fine... I setup now an automation which runs nixpkgs review on the three relevant platforms so future auto PRs with such kind of bugs should be caught!

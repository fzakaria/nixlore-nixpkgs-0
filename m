From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy needed for PRs that are seemingly abandoned by their author
Date: Fri, 25 Jul 2025 15:47:11 +0000
Message-ID: <427163.c3118830372@nixpkgs.nixlore.dev>
In-Reply-To: <427163@nixpkgs.nixlore.dev>
References: <427163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427163#issuecomment-3118830372
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Again, relying entirely on a bot is not reliable.

Sorry, I meant *mostly* automate. I'm almost certain it would be a single config change to make it say something along the lines of "This PR has been inactive for `<time>` and if it continues to stay inactive for `<time>`, other people might request to take it over. If you are considering doing this, you should give the original author `<time>` additional notice before opening your own PR, and make sure to appropriately set git attribution."

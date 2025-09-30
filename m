From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ente-desktop: 1.7.11 -> 1.7.14
Date: Tue, 30 Sep 2025 18:12:01 +0000
Message-ID: <447316.c3353289032@nixpkgs.nixlore.dev>
In-Reply-To: <447316@nixpkgs.nixlore.dev>
References: <447316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447316#issuecomment-3353289032
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, just checked the logs after waking up. Seems like this package never worked on Darwin. So this backport can go ahead, but there needs to be a separate issue or PR about the Darwin build failure

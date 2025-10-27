From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stringzilla: 4.2.1 -> 4.2.2
Date: Mon, 27 Oct 2025 09:46:43 +0000
Message-ID: <456141.c3450378530@nixpkgs.nixlore.dev>
In-Reply-To: <456141@nixpkgs.nixlore.dev>
References: <456141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456141#issuecomment-3450378530
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ashvardanian/StringZilla/pull/263 has been solved so I could remove the fix. I've also tried removing the darwin patch and everything seems to build, I don't know at what point that became unnecessary.

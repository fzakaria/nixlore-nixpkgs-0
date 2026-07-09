From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-openai: 1.3.5 -> 1.4.1
Date: Thu, 09 Jul 2026 05:15:26 +0000
Message-ID: <539718.c4921792727@nixpkgs.nixlore.dev>
In-Reply-To: <539718@nixpkgs.nixlore.dev>
References: <539718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539718#issuecomment-4921792727
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mlflow` and related build failures are due to pandas 3.x upgrade.

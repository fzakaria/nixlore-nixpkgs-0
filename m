From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poezio: ModuleNotFoundError: No module named 'pipes'
Date: Mon, 09 Feb 2026 01:25:22 +0000
Message-ID: <488520.c3868804473@nixpkgs.nixlore.dev>
In-Reply-To: <488520@nixpkgs.nixlore.dev>
References: <488520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488520#issuecomment-3868804473
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ModuleNotFoundError: No module named 'pipes'`

We need to add [standard-pipes](https://pypi.org/project/standard-pipes/) to poezio's dependencies.

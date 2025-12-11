From: "f0rki" <f0rki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: 0.66.0 -> 0.68.2
Date: Thu, 11 Dec 2025 07:53:52 +0000
Message-ID: <469733.c3640686860@nixpkgs.nixlore.dev>
In-Reply-To: <469733@nixpkgs.nixlore.dev>
References: <469733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469733#issuecomment-3640686860
X-GitHub-Login: f0rki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wondering what is the preferred way: `GOEXPERIMENT = "..."` or `env.GOEXPERIMENT = "..."`. Both seem to be used in other packages?

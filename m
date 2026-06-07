From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archon-lite: init at 9.3.66
Date: Sun, 07 Jun 2026 23:26:35 +0000
Message-ID: <529294.c4644416622@nixpkgs.nixlore.dev>
In-Reply-To: <529294@nixpkgs.nixlore.dev>
References: <529294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529294#issuecomment-4644416622
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-vet Hi, I am sorry to bother you but I cannot seem to figure out how to add the requested `strictDeps = true;` and `__structuredAttrs = true;` whilst using `appimageTools` that are necessary for this application. At least in the current iteration of the PR they seemingly are present, but the vetting tool tells me something remains wrong. I have been unable to find documentation that would help me ahead with this, is there anywhere you can direct me to look?

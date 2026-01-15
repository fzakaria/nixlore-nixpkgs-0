From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Thu, 15 Jan 2026 08:52:37 +0000
Message-ID: <479581.c3753612401@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3753612401
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@golddranks I have defined a `lima-full` package in my local setup to simplify enabling additional agents.
I can submit a PR if this solution is useful for others. Does this address what you are looking for?
You can try it out using: `nix shell github:kachick/dotfiles/cffc3e0db55b9a8a5bf39dfde598d2e4674a2e56#lima-full`

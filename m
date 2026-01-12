From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.3.1 -> 2025.3.1.1
Date: Mon, 12 Jan 2026 22:33:38 +0000
Message-ID: <479506.c3740821765@nixpkgs.nixlore.dev>
In-Reply-To: <479506@nixpkgs.nixlore.dev>
References: <479506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479506#issuecomment-3740821765
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that it has picked up new maven dependencies for idea as well? I never looked into the details of how that script actually works, it might be intentional.

Edit: currently on phone and hard to read the diff, but it might just be that the ordering isn't stable, will look into that

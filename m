From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPython*`: Document arguments unable to reference directly from `finalAttrs`
Date: Mon, 05 Jan 2026 03:32:27 +0000
Message-ID: <477007.c3708823732@nixpkgs.nixlore.dev>
In-Reply-To: <477007@nixpkgs.nixlore.dev>
References: <477007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477007#issuecomment-3708823732
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are [a few instances of this pattern](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22format+%3D+%5C%22wheel%5C%22%3B%22+%22fetchPypi%22+%22format%22&type=code), at least for `format = "wheel"`

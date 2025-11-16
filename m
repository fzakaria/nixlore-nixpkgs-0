From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Sun, 16 Nov 2025 19:12:44 +0000
Message-ID: <426611.c3539152712@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3539152712
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building various things with a combination of this PR and the orc and google-cloud-cpp bumps now. I can confirm that `python3Packages.pyiceberg` fails now. I didn't find any upstream issues of prs about it yet.

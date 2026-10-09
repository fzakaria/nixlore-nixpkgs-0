From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: make infrastructure aware of Mikan
Date: Fri, 09 Oct 2026 09:47:36 +0000
Message-ID: <572074.r5468456778@nixpkgs.nixlore.dev>
In-Reply-To: <572074@nixpkgs.nixlore.dev>
References: <572074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572074#pullrequestreview-5468456778
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels strange to me to include specific infrastructure for working with a fork, but not actually include the package for that fork. I assume this has to be used by overlaying Agda? Edit: I should have read the PR description

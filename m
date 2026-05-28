From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] factor: refactor deploy to embed image + setting 0.101 as the default packages
Date: Thu, 28 May 2026 04:01:24 +0000
Message-ID: <522173.c4560733157@nixpkgs.nixlore.dev>
In-Reply-To: <522173@nixpkgs.nixlore.dev>
References: <522173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522173#issuecomment-4560733157
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg creating a test & working with/cleaning up an LLM (DeepSeek) thru the 0.101 missing file moved to `.out` error led me to this approach instead which seems like it’s smaller, simpler—just disruptive. I wish I knew the deployment script setup better to understand the consequences of this approach, but I am just getting started with Factor (& as such I want to use 0.101 packages). You have a review?

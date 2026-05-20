From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Wed, 20 May 2026 19:28:22 +0000
Message-ID: <521248.c4501889545@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4501889545
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chrisportela could this be due to sandbox=relaxed not being set?
> 
> Also try building again, this should be the last fix needed for the hash issue.

@mkg20001 This mac is running with `sandbox: no`, so I don't think so. I kicked off another build https://github.com/0xaio/nixpkgs-review-gha/actions/runs/26184949909

QQ, are the logs are accessible for you if I was to link to something in there?

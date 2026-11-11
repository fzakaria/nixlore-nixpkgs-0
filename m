From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soju: enable structuredAttrs
Date: Wed, 11 Nov 2026 11:01:56 +0000
Message-ID: <586663.c6794063630@nixpkgs.nixlore.dev>
In-Reply-To: <586663@nixpkgs.nixlore.dev>
References: <586663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586663#issuecomment-6794063630
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a sandbox issue, should be unrelated to the changes in this PR. I tried `__darwinAllowLocalNetworking = true`, but that wasn't enough.

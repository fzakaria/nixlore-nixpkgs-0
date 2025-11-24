From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 05:13:15 +0000
Message-ID: <459416.c3568958365@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#issuecomment-3568958365
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master and added comments. Also introduced the `setRunpathEntries` utility.

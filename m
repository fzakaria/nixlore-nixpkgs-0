From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bpg_proxmox: init at 0.84.1
Date: Tue, 14 Oct 2025 09:26:15 +0000
Message-ID: <447750.c3400918869@nixpkgs.nixlore.dev>
In-Reply-To: <447750@nixpkgs.nixlore.dev>
References: <447750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447750#issuecomment-3400918869
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the name of one of the providers but forgot to update the alias, fix in https://github.com/NixOS/nixpkgs/pull/451911.

Also needed to make a minor fix for the update scripts: https://github.com/NixOS/nixpkgs/pull/452424.

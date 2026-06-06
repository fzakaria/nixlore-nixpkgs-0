From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: 1.1.23 -> 1.21
Date: Sat, 06 Jun 2026 20:01:19 +0000
Message-ID: <524312.c4640212913@nixpkgs.nixlore.dev>
In-Reply-To: <524312@nixpkgs.nixlore.dev>
References: <524312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524312#issuecomment-4640212913
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to be a downgrade, same issue as in 

* https://github.com/NixOS/nixpkgs/pull/368019

try version 1.1.24, and consider maybe adding a version regex to the update script

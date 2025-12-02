From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with users.mutableUsers = false
Date: Tue, 02 Dec 2025 01:35:04 +0000
Message-ID: <466978.c3599724126@nixpkgs.nixlore.dev>
In-Reply-To: <466978@nixpkgs.nixlore.dev>
References: <466978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466978#issuecomment-3599724126
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any logs or other supplementary addenda? It seems like other people were able to install NixOS with `users.mutableUsers = false`, although some encountered some other issues that would appear not related to yours.

Sorry but no, I installed it from a live ISO with completely wiped disks. The only thing that can i say is that I used disko for declarative mounting, at config i use luks on disks and nixos-install itself was from flake

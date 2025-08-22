From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Fri, 22 Aug 2025 18:27:07 +0000
Message-ID: <432251.c3215247800@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3215247800
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HUH. That is fascinating... I guess something does try to create /var/run then, and creates it as a directory.
I don't have gdm on here, i do have NM, so i'll look into gdm first i guess. But this is weird, you are definitely not the only one running gdm!

From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: initialize 4.0.1 as spark_4_0 and update default vers.
Date: Sun, 26 Oct 2025 08:16:32 +0000
Message-ID: <441064.c3448168588@nixpkgs.nixlore.dev>
In-Reply-To: <441064@nixpkgs.nixlore.dev>
References: <441064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441064#issuecomment-3448168588
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c4patino after the hadoop PR got merged, the spark test passes on x86_64-linux. Can you please apply https://github.com/user-attachments/files/22757621/spark_jdk_version_fix.patch to get it working on aarch64-linux?

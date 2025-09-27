From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.0.8 -> 4.1.0
Date: Sat, 27 Sep 2025 21:36:39 +0000
Message-ID: <446758.c3342062817@nixpkgs.nixlore.dev>
In-Reply-To: <446758@nixpkgs.nixlore.dev>
References: <446758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446758#issuecomment-3342062817
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I skipped building kitty and mise because they are large builds and are failing. If indeed this two apps break, they will need to be fixed by those teams anyway.

fishPlugins.fzf-fish is already failing on darwin.

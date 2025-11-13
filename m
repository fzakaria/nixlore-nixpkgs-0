From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.2.0 -> 4.2.1
Date: Thu, 13 Nov 2025 18:12:54 +0000
Message-ID: <461243.c3529086393@nixpkgs.nixlore.dev>
In-Reply-To: <461243@nixpkgs.nixlore.dev>
References: <461243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461243#issuecomment-3529086393
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue introduced by the last staging-next merge. I'm currently bisecting to see if I can track down the offending change. For the purposes of this PR, we can move forward as fish on darwin is already broken in master.

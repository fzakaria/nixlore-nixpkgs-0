From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 19.4.2 -> 19.4.4
Date: Fri, 04 Dec 2026 21:18:33 +0000
Message-ID: <597646.c7424514152@nixpkgs.nixlore.dev>
In-Reply-To: <597646@nixpkgs.nixlore.dev>
References: <597646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597646#issuecomment-7424514152
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about backporting and starting to do so for omp. I don't want to backport every release though as it's too tedious. I'm leaning towards backporting roughly every final patch release. e.g. if they released 19.5.0 then I'd backport up to 19.4.4.

I'll probably try and automate this somehow. Undecided how yet. :)

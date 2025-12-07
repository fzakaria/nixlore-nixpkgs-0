From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix and update En Croissant package
Date: Sun, 07 Dec 2025 19:20:24 +0000
Message-ID: <466013.r3549516772@nixpkgs.nixlore.dev>
In-Reply-To: <466013@nixpkgs.nixlore.dev>
References: <466013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466013#pullrequestreview-3549516772
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wrote a very similar change without realizing this PR was open. You can see it here https://github.com/NixOS/nixpkgs/compare/master...dyfrgi:nixpkgs:fix-en-croissant. It's very similar except for using a different approach to editing tauri.conf.json and not explicitly requiring libsoup_3.

Reviewed-by: dyfrgi <dyfrgi@users.noreply.github.com>

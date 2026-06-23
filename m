From: "zabenn" <zabenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Tue, 23 Jun 2026 16:51:55 +0000
Message-ID: <533148.c4781494526@nixpkgs.nixlore.dev>
In-Reply-To: <533148@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#issuecomment-4781494526
X-GitHub-Login: zabenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   :x: 3 packages failed to build:
>
>
>
>
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_6.godot-mono, godot_4-mono, godot_4_6-mono)
>
>
- godot_4_5-mono (godotPackages_4_5.godot-mono)
>
>
- godot_4_7-mono (godotPackages_4_7.godot-mono)
>
>

Hmm, do the logs indicate what the issue might be? Or does mono not normally build on Darwin?

From: "brubsby" <brubsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Sun, 23 Nov 2025 02:48:00 +0000
Message-ID: <463065.c3567406300@nixpkgs.nixlore.dev>
In-Reply-To: <463065@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#issuecomment-3567406300
X-GitHub-Login: brubsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the requested changes and squashed the commits. Though as I learn more about NixOS I'm not sure if a wrapper that changes directories was the best thing to do here. Should I leave this behavior up to the user to manage with home-manager? Or is this my solution here pretty idiomatic?

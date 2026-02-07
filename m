From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Sat, 07 Feb 2026 13:28:48 +0000
Message-ID: <480836.r3767048838@nixpkgs.nixlore.dev>
In-Reply-To: <480836@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#pullrequestreview-3767048838
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we also include whisper-cpp as an optional dependency, since it seems to use it to run models locally? We should also install shell completions.

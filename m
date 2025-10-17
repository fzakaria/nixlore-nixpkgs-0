From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-whatsapp: 0.12.5 -> 25.10
Date: Fri, 17 Oct 2025 07:52:30 +0000
Message-ID: <452616.c3414286666@nixpkgs.nixlore.dev>
In-Reply-To: <452616@nixpkgs.nixlore.dev>
References: <452616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452616#issuecomment-3414286666
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's usually a little nicer to do `inherit tag;` instead of `tag = tag;`, but feel free to do this on the next update, not going to make a review-cycle for that.

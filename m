From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 4.6.2 -> 4.6.3
Date: Thu, 23 Oct 2025 14:34:32 +0000
Message-ID: <454915.c3437370238@nixpkgs.nixlore.dev>
In-Reply-To: <454915@nixpkgs.nixlore.dev>
References: <454915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454915#issuecomment-3437370238
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to upstream, MuseScore should not be built with QT 6.10 just yet. I've built musescore locally using QT 6.10 and it openned and loaded a simple score just fine. Should we worry about that? 

https://github.com/musescore/MuseScore/pull/30691#pullrequestreview-3370169635

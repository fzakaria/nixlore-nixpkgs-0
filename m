From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 3.3.0 -> 4.0.4, switch to qt6
Date: Thu, 05 Feb 2026 18:55:00 +0000
Message-ID: <487224.c3855566637@nixpkgs.nixlore.dev>
In-Reply-To: <487224@nixpkgs.nixlore.dev>
References: <487224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487224#issuecomment-3855566637
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used frescobaldi quite a bit a few years ago, and in terms of functionality i don't see immediate issues. It is basically just a split editor for lilypond, using webengine to display PDFs, and that does work. I am fairly confident in frescobaldi itself being fine, and was more worried about the potential cost of adding webengine into pyqt6.

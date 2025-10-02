From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: fails to build projects based on `esp-idf` framework due to platformio
Date: Thu, 02 Oct 2025 14:44:20 +0000
Message-ID: <442676.c3361537870@nixpkgs.nixlore.dev>
In-Reply-To: <442676@nixpkgs.nixlore.dev>
References: <442676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442676#issuecomment-3361537870
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same thing, and it affects the web UI as well.

Since some recent ESP32s like the ESP32c6 aren't supported by the arduino platform, this makes them unusable.

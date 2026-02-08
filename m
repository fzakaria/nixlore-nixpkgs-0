From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poor line in nixpkgs manual, chapter #mkderivation-recursive-attributes
Date: Sun, 08 Feb 2026 09:34:54 +0000
Message-ID: <488258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488258
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you pass a function to mkDerivation, it will receive as its argument the final arguments, including the overrides when reinvoked via overrideAttrs.

[Source permalink.](https://github.com/NixOS/nixpkgs/blob/70d86657e09ede8dd3a6aa2a47774d93f354398b/doc/stdenv/stdenv.chapter.md?plain=1#L516)
[Live manual link.](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes:~:text=If%20you%20pass%20a%20function%20to)

The line is either grammatically incorrect, has a typo, or is just plain confusing.

> [!NOTE]
> Please do not assign yourself this issue, I have already revised the line locally and will PR it momentarily.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488258

From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.7 -> 4.15.8
Date: Mon, 23 Feb 2026 14:41:41 +0000
Message-ID: <490617.c3945162376@nixpkgs.nixlore.dev>
In-Reply-To: <490617@nixpkgs.nixlore.dev>
References: <490617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490617#issuecomment-3945162376
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490617`
Commit: [`55a5e1c66c6577c5bc39250a52b506d940b0c6e8`](https://github.com/NixOS/nixpkgs/commit/55a5e1c66c6577c5bc39250a52b506d940b0c6e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55a5e1c66c6577c5bc39250a52b506d940b0c6e8..pull/490617/head))
Merge: [`477e85d8e0dbe4d0d290a555dc4193af3d9afb61`](https://github.com/NixOS/nixpkgs/commit/477e85d8e0dbe4d0d290a555dc4193af3d9afb61)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22300466879

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- acl2
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist
- simbaplusplus

  :white_check_mark: 125 packages built:

- alive2
- angr-management
- angr-management.dist
- boogie (dotnetPackages.Boogie)
- circt
- circt.dev
- circt.lib
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dafny
- exo
- exo.dist
- ghidra-extensions.kaiju
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.copilot
- haskellPackages.copilot-language
- haskellPackages.copilot-language.doc
- haskellPackages.copilot-libraries
- haskellPackages.copilot-libraries.doc
- haskellPackages.copilot-theorem
- haskellPackages.copilot-theorem.doc
- haskellPackages.copilot.doc
- haskellPackages.hasmtlib
- haskellPackages.hasmtlib.doc
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.liquid-fixpoint
- haskellPackages.liquid-fixpoint.doc
- haskellPackages.liquidhaskell
- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell-boot.doc
- haskellPackages.liquidhaskell.doc
- haskellPackages.rest-rewrite
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-process.doc
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- iprover
- key
- ocamlPackages.opam-client
- ocamlPackages.opam-solver
- ocamlPackages.oui
- ocamlPackages.smtml
- ocamlPackages.symex
- ocamlPackages.z3
- ocamlPackages_latest.opam-client
- ocamlPackages_latest.opam-solver
- ocamlPackages_latest.oui
- ocamlPackages_latest.smtml
- ocamlPackages_latest.symex
- ocamlPackages_latest.z3
- owi
- pony-corral
- ponyc
- prusa-slicer
- prusa-slicer.debug
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- z3.python (python313Packages.z3-solver)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.bap
- python314Packages.bap.dist
- python314Packages.claripy
- python314Packages.claripy.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.model-checker
- python314Packages.model-checker.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.z3-solver (python314Packages.z3-solver.dev, python314Packages.z3-solver.lib, python314Packages.z3-solver.python)
- sail-riscv
- sby
- solc
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
- symcc
- ugarit
- z3
- z3-tptp
- z3.dev
- z3.lib

---

Error logs: `x86_64-linux`

acl2
<pre>   |         (:EXECUTABLE-COUNTERPART LEN)
   |         (:EXECUTABLE-COUNTERPART UNARY--)
   |         (:FAKE-RUNE-FOR-LINEAR NIL)
   |         (:FAKE-RUNE-FOR-TYPE-SET NIL)
   |         (:REWRITE GL::SHAPE-SPEC-OBJ-IN-RANGE-BACKCHAIN-INTEGER-1))
   | Hint-events: ((:CLAUSE-PROCESSOR GL::GLCP)
   |               (:CLAUSE-PROCESSOR REMOVE-FIRST-HYP-CP))
   | Time:  1.14 seconds (prove: 1.14, print: 0.00, other: 0.00)
   | Prover steps counted:  495
   | :INVISIBLE
   | Exit code from ACL2 is 137
   | capabilities.cert seems to be missing

**CERTIFICATION FAILED** for /nix/store/4lsbw5jqlb2ga52548n21190mrs8wv1i-acl2-8.6/share/acl2/books/workshops/2023/kwan-xin-young/capabilities.lisp

make: *** [/nix/store/4lsbw5jqlb2ga52548n21190mrs8wv1i-acl2-8.6/share/acl2/books/build/make_cert:116: workshops/2023/kwan-xin-young/capabilities.cert] Error 1
make: *** Waiting for unfinished jobs....
Built /nix/store/4lsbw5jqlb2ga52548n21190mrs8wv1i-acl2-8.6/share/acl2/books/centaur/vl2014/mlib/remove-bad.cert (157.286s) at 23-Feb-2026 14:30:30.738
Built /nix/store/4lsbw5jqlb2ga52548n21190mrs8wv1i-acl2-8.6/share/acl2/books/workshops/2015/jain-manolios/support/stack-machine/buffered-stack-cap-2.cert (712.641s) at 23-Feb-2026 14:33:57.764
Built /nix/store/4lsbw5jqlb2ga52548n21190mrs8wv1i-acl2-8.6/share/acl2/books/projects/filesystems/eqfat.cert (1143.891s) at 23-Feb-2026 14:40:40.112</pre>

python313Packages.deal-solver
<pre>tests/test_stdlib/test_random.py: 8 warnings
tests/test_stdlib/test_re.py: 98 warnings
tests/test_types/test_float.py: 198 warnings
tests/test_types/test_int.py: 100 warnings
  /build/source/deal_solver/_eval_expr.py:294: DeprecationWarning: importing &#x27;FunctionDef&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if isinstance(target, (astroid.FunctionDef, astroid.UnboundMethod)):

tests/test_subcalls.py::test_call_another_kwarg
tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /build/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_model.py::test_model_skip_helpers2 - AssertionError: assert &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; == &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt;
 +  where &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; = Proof(conclusion=&lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt;, description=&#x27;assertion&#x27;, error=ProveError(&#x27;timeout&#x27;), example=None).conclusion
 +  and   &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt; = Conclusion.FAIL
========== 1 failed, 6590 passed, 17815 warnings in 92.08s (0:01:32) ===========</pre>

python314Packages.deal-solver
<pre>    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_model.py::test_model_skip_helpers2 - AssertionError: assert &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; == &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt;
 +  where &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; = Proof(conclusion=&lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt;, description=&#x27;assertion&#x27;, error=ProveError(&#x27;timeout&#x27;), example=None).conclusion
 +  and   &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt; = Conclusion.FAIL
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
========== 5 failed, 6586 passed, 17811 warnings in 65.54s (0:01:05) ===========</pre>

simbaplusplus
<pre>/nix/store/f36xxmmzivp37h20k4id9a1vximc508n-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
/build/source/LLVMParser.cpp:2324:21: warning: &#x27;void llvm::Instruction::insertBefore(llvm::Instruction*)&#x27; is deprecated: Use iterators as instruction positions [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2324 |   NewI-&gt;insertBefore(F-&gt;getEntryBlock().getTerminator());
      |   ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/f36xxmmzivp37h20k4id9a1vximc508n-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:217:37: note: declared here
  217 |                            &quot;&quot;) void insertBefore(Instruction *InsertPos);
      |                                     ^~~~~~~~~~~~
/build/source/LLVMParser.cpp:2331:72: warning: &#x27;llvm::InsertPosition::InsertPosition(llvm::Instruction*)&#x27; is deprecated: Use BasicBlock::iterators for insertion instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2331 |                                        F-&gt;getEntryBlock().getTerminator());
      |                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/f36xxmmzivp37h20k4id9a1vximc508n-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/LSiMBA++.dir/build.make:93: CMakeFiles/LSiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:318: CMakeFiles/LSiMBA++.dir/all] Error 2
make[2]: *** [CMakeFiles/SiMBA++.dir/build.make:93: CMakeFiles/SiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:286: CMakeFiles/SiMBA++.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 16 packages failed to build:

- acl2
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist
- simbaplusplus

  :white_check_mark: 125 packages built:

- alive2
- angr-management
- angr-management.dist
- boogie (dotnetPackages.Boogie)
- circt
- circt.dev
- circt.lib
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dafny
- exo
- exo.dist
- ghidra-extensions.kaiju
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.copilot
- haskellPackages.copilot-language
- haskellPackages.copilot-language.doc
- haskellPackages.copilot-libraries
- haskellPackages.copilot-libraries.doc
- haskellPackages.copilot-theorem
- haskellPackages.copilot-theorem.doc
- haskellPackages.copilot.doc
- haskellPackages.hasmtlib
- haskellPackages.hasmtlib.doc
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.liquid-fixpoint
- haskellPackages.liquid-fixpoint.doc
- haskellPackages.liquidhaskell
- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell-boot.doc
- haskellPackages.liquidhaskell.doc
- haskellPackages.rest-rewrite
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-process.doc
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- iprover
- key
- ocamlPackages.opam-client
- ocamlPackages.opam-solver
- ocamlPackages.oui
- ocamlPackages.smtml
- ocamlPackages.symex
- ocamlPackages.z3
- ocamlPackages_latest.opam-client
- ocamlPackages_latest.opam-solver
- ocamlPackages_latest.oui
- ocamlPackages_latest.smtml
- ocamlPackages_latest.symex
- ocamlPackages_latest.z3
- owi
- pony-corral
- ponyc
- prusa-slicer
- prusa-slicer.debug
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- z3.python (python313Packages.z3-solver)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.bap
- python314Packages.bap.dist
- python314Packages.claripy
- python314Packages.claripy.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.model-checker
- python314Packages.model-checker.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.z3-solver (python314Packages.z3-solver.dev, python314Packages.z3-solver.lib, python314Packages.z3-solver.python)
- sail-riscv
- sby
- solc
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
- symcc
- ugarit
- z3
- z3-tptp
- z3.dev
- z3.lib

---

Error logs: `aarch64-linux`

acl2
<pre>  4:            Ignore error and continue loading file &quot;/nix/store/gd920ibn7m8ldc4sqmvv7y8n85d9fx0a-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  5:            Abort loading file &quot;/nix/store/gd920ibn7m8ldc4sqmvv7y8n85d9fx0a-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  6:            Retry EVAL of current toplevel form.
  7:            Ignore error and continue loading file &quot;/nix/store/gd920ibn7m8ldc4sqmvv7y8n85d9fx0a-acl2-8.6/share/acl2/init.lisp&quot;.
  8:            Abort loading file &quot;/nix/store/gd920ibn7m8ldc4sqmvv7y8n85d9fx0a-acl2-8.6/share/acl2/init.lisp&quot;.
  9:            Exit debugger, returning to top level.

(SB-INT:SIMPLE-EVAL-IN-LEXENV (ERROR &quot;This Lisp is unsuitable for ACL2, because it failed ~%a check that ~
          floating-point overflow causes an error.&quot;) #&lt;NULL-LEXENV&gt;)
0]
T
* make[3]: Entering directory &#x27;/nix/store/gd920ibn7m8ldc4sqmvv7y8n85d9fx0a-acl2-8.6/share/acl2&#x27;
Compile FAILED: file acl2-status.txt is missing.
make[3]: *** [GNUmakefile:410: check_compile_ok] Error 1
make[3]: Leaving directory &#x27;/nix/store/gd920ibn7m8ldc4sqmvv7y8n85d9fx0a-acl2-8.6/share/acl2&#x27;
make[2]: *** [GNUmakefile:471: compile] Error 2
make[2]: Leaving directory &#x27;/nix/store/gd920ibn7m8ldc4sqmvv7y8n85d9fx0a-acl2-8.6/share/acl2&#x27;
make[1]: *** [GNUmakefile:457: full] Error 2
make[1]: Leaving directory &#x27;/nix/store/gd920ibn7m8ldc4sqmvv7y8n85d9fx0a-acl2-8.6/share/acl2&#x27;
make: *** [GNUmakefile:727: large] Error 2</pre>

python313Packages.deal-solver
<pre>tests/test_stdlib/test_random.py: 8 warnings
tests/test_stdlib/test_re.py: 98 warnings
tests/test_types/test_float.py: 198 warnings
tests/test_types/test_int.py: 100 warnings
  /build/source/deal_solver/_eval_expr.py:294: DeprecationWarning: importing &#x27;FunctionDef&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if isinstance(target, (astroid.FunctionDef, astroid.UnboundMethod)):

tests/test_subcalls.py::test_call_another_kwarg
tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /build/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_model.py::test_model_skip_helpers2 - AssertionError: assert &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; == &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt;
 +  where &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; = Proof(conclusion=&lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt;, description=&#x27;assertion&#x27;, error=ProveError(&#x27;timeout&#x27;), example=None).conclusion
 +  and   &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt; = Conclusion.FAIL
=============== 1 failed, 6590 passed, 17815 warnings in 55.94s ================</pre>

python314Packages.deal-solver
<pre>    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_model.py::test_model_skip_helpers2 - AssertionError: assert &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; == &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt;
 +  where &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; = Proof(conclusion=&lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt;, description=&#x27;assertion&#x27;, error=ProveError(&#x27;timeout&#x27;), example=None).conclusion
 +  and   &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt; = Conclusion.FAIL
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
=============== 5 failed, 6586 passed, 17811 warnings in 55.13s ================</pre>

simbaplusplus
<pre> 2320 |                                            F-&gt;getEntryBlock().getTerminator());
      |                                            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/4s30hy5240j3rvn10w4v55c9xvdn2slb-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
/build/source/LLVMParser.cpp:2324:21: warning: &#x27;void llvm::Instruction::insertBefore(llvm::Instruction*)&#x27; is deprecated: Use iterators as instruction positions [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2324 |   NewI-&gt;insertBefore(F-&gt;getEntryBlock().getTerminator());
      |   ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/4s30hy5240j3rvn10w4v55c9xvdn2slb-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:217:37: note: declared here
  217 |                            &quot;&quot;) void insertBefore(Instruction *InsertPos);
      |                                     ^~~~~~~~~~~~
/build/source/LLVMParser.cpp:2331:72: warning: &#x27;llvm::InsertPosition::InsertPosition(llvm::Instruction*)&#x27; is deprecated: Use BasicBlock::iterators for insertion instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2331 |                                        F-&gt;getEntryBlock().getTerminator());
      |                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/4s30hy5240j3rvn10w4v55c9xvdn2slb-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/SiMBA++.dir/build.make:93: CMakeFiles/SiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:286: CMakeFiles/SiMBA++.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 66 packages failed to build:

- alive2
- boogie (dotnetPackages.Boogie)
- dafny
- hal-hardware-analyzer
- haskellPackages.copilot
- haskellPackages.copilot-language
- haskellPackages.copilot-libraries
- haskellPackages.copilot-libraries.doc
- haskellPackages.copilot-theorem
- haskellPackages.copilot.doc
- haskellPackages.hasmtlib
- haskellPackages.hasmtlib.doc
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.liquid-fixpoint
- haskellPackages.liquid-fixpoint.doc
- haskellPackages.liquidhaskell
- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell-boot.doc
- haskellPackages.liquidhaskell.doc
- haskellPackages.rest-rewrite
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- key
- ocamlPackages.oui
- ocamlPackages.symex
- ocamlPackages_latest.oui
- ocamlPackages_latest.symex
- pony-corral
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.bap
- python314Packages.bap.dist
- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist
- python314Packages.model-checker
- python314Packages.model-checker.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- sail-riscv
- simbaplusplus
- ugarit

  :white_check_mark: 30 packages built:

- circt
- circt.dev
- circt.lib
- haskellPackages.copilot-language.doc
- haskellPackages.copilot-theorem.doc
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-process.doc
- ocamlPackages.opam-client
- ocamlPackages.opam-solver
- ocamlPackages.smtml
- ocamlPackages.z3
- ocamlPackages_latest.opam-client
- ocamlPackages_latest.opam-solver
- ocamlPackages_latest.smtml
- ocamlPackages_latest.z3
- ponyc
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- z3.python (python313Packages.z3-solver)
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.claripy
- python314Packages.claripy.dist
- python314Packages.z3-solver (python314Packages.z3-solver.dev, python314Packages.z3-solver.lib, python314Packages.z3-solver.python)
- z3
- z3-tptp
- z3.dev
- z3.lib

---

Error logs: `x86_64-darwin`

alive2
<pre>    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /nix/build/nix-4628-3658830449/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 3 minutes 47 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3
[1/47] Generating version_gen.h.tmp
[2/47] Generating version_gen.h
[3/47] Building CXX object CMakeFiles/ir.dir/ir/constant.cpp.o
[4/47] Building CXX object CMakeFiles/ir.dir/ir/fast_math.cpp.o
[5/47] Building CXX object CMakeFiles/ir.dir/ir/attrs.cpp.o</pre>

haskellPackages.copilot-language
<pre>Warning: Copilot.Language.Operators.Struct: could not find link destinations for:
        - Copilot.Language.Operators.Struct.ProjectionS
        - Copilot.Language.Operators.Array.ProjectionA
Warning: Copilot.Language.Operators.Propositional: could not find link destinations for:
        - Copilot.Language.Operators.Propositional.Negatable
Warning: Copilot.Language.Operators.Array: could not find link destinations for:
        - Copilot.Language.Operators.Array.ProjectionA
Warning: Copilot.Language: could not find link destinations for:
        - Copilot.Language.Operators.Array.ProjectionA
Documentation created: dist/doc/html/copilot-language/,
dist/doc/html/copilot-language/copilot-language.txt
Preprocessing test suite &#x27;unit-tests&#x27; for copilot-language-4.5.1...
Running phase: installPhase
Installing library in /nix/store/12vzj7qssgkblh0c92r0wwpjmaaxvxmd-copilot-language-4.5.1/lib/ghc-9.10.3/lib/x86_64-osx-ghc-9.10.3-d197/copilot-language-4.5.1-GnTk5ak2M7eATEkwZoBLDd
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-38413-1176763206/ in /nix/store/12vzj7qssgkblh0c92r0wwpjmaaxvxmd-copilot-language-4.5.1...
patching script interpreter paths in /nix/store/12vzj7qssgkblh0c92r0wwpjmaaxvxmd-copilot-language-4.5.1
stripping (with command strip and flags -S) in  /nix/store/12vzj7qssgkblh0c92r0wwpjmaaxvxmd-copilot-language-4.5.1/lib
checking for references to /nix/var/nix/builds/nix-38413-1176763206/ in /nix/store/7l4dgiv7cb917xcfhq6fhsnrlk0xlp62-copilot-language-4.5.1-doc...
patching script interpreter paths in /nix/store/7l4dgiv7cb917xcfhq6fhsnrlk0xlp62-copilot-language-4.5.1-doc</pre>

haskellPackages.copilot-theorem
<pre>        - Copilot.Theorem.Prover.Backend.checkSat
        - Copilot.Theorem.Prover.Backend.setLogic
        - Copilot.Theorem.Prover.Backend.declFun
        - Copilot.Theorem.Prover.Backend.assert
Warning: Copilot.Theorem.Kind2: could not find link destinations for:
        - Copilot.Theorem.TransSys.Spec.TransSys
        - Copilot.Theorem.TransSys.Spec.PropId
Documentation created: dist/doc/html/copilot-theorem/,
dist/doc/html/copilot-theorem/copilot-theorem.txt
Preprocessing test suite &#x27;unit-tests&#x27; for copilot-theorem-4.5.1...
haddockPhase completed in 47 seconds
Running phase: installPhase
Installing library in /nix/store/yvrjwnb38fvgfvvin7kbd7ijic58wckc-copilot-theorem-4.5.1/lib/ghc-9.10.3/lib/x86_64-osx-ghc-9.10.3-d197/copilot-theorem-4.5.1-GKWNn8zlwBdEhO9PlE1LNP
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-90388-3044629885/ in /nix/store/yvrjwnb38fvgfvvin7kbd7ijic58wckc-copilot-theorem-4.5.1...
patching script interpreter paths in /nix/store/yvrjwnb38fvgfvvin7kbd7ijic58wckc-copilot-theorem-4.5.1
stripping (with command strip and flags -S) in  /nix/store/yvrjwnb38fvgfvvin7kbd7ijic58wckc-copilot-theorem-4.5.1/lib
checking for references to /nix/var/nix/builds/nix-90388-3044629885/ in /nix/store/ay9xgfrkrqb0yxkchgx3jxln1py2h1sq-copilot-theorem-4.5.1-doc...
patching script interpreter paths in /nix/store/ay9xgfrkrqb0yxkchgx3jxln1py2h1sq-copilot-theorem-4.5.1-doc
fixupPhase completed in 40 seconds</pre>

python313Packages.deal-solver
<pre>tests/test_stdlib/test_random.py: 8 warnings
tests/test_stdlib/test_re.py: 98 warnings
tests/test_types/test_float.py: 198 warnings
tests/test_types/test_int.py: 100 warnings
  /nix/var/nix/builds/nix-80725-1312810434/source/deal_solver/_eval_expr.py:294: DeprecationWarning: importing &#x27;FunctionDef&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if isinstance(target, (astroid.FunctionDef, astroid.UnboundMethod)):

tests/test_subcalls.py::test_call_another_kwarg
tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /nix/var/nix/builds/nix-80725-1312810434/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_model.py::test_model_skip_helpers2 - AssertionError: assert &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; == &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt;
 +  where &lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt; = Proof(conclusion=&lt;Conclusion.SKIP: &#x27;skipped&#x27;&gt;, description=&#x27;assertion&#x27;, error=ProveError(&#x27;timeout&#x27;), example=None).conclusion
 +  and   &lt;Conclusion.FAIL: &#x27;failed&#x27;&gt; = Conclusion.FAIL
=============== 1 failed, 6590 passed, 17757 warnings in 34.12s ================</pre>

python314Packages.deal-solver
<pre>tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /nix/var/nix/builds/nix-50238-1872210280/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
=============== 4 failed, 6587 passed, 17753 warnings in 24.33s ================</pre>

ugarit
<pre>      |                   ^~~~~~~~~~~~
&lt;built-in&gt;:64:22: note: expanded from macro &#x27;__LONG_MAX__&#x27;
   64 | #define __LONG_MAX__ 9223372036854775807L
      |                      ^~~~~~~~~~~~~~~~~~~~
/nix/store/5d4pbcy6wl0cirq4whgm1sw6ahwj227j-chicken-4.13.0/include/chicken/chicken.h:1055:38: note: expanded from macro &#x27;C_mk_bool&#x27;
 1055 | #define C_mk_bool(x)               ((x) ? C_SCHEME_TRUE : C_SCHEME_FALSE)
      |                                      ^
/nix/store/5d4pbcy6wl0cirq4whgm1sw6ahwj227j-chicken-4.13.0/include/chicken/chicken.h:2201:35: warning: implicit conversion from &#x27;unsigned long&#x27; to &#x27;double&#x27; changes value from 18446744073709551615 to 18446744073709551616 [-Wimplicit-const-int-float-conversion]
 2201 |   return C_mk_bool(m &gt;= 0 &amp;&amp; m &lt;= C_UWORD_MAX);
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
/nix/store/5d4pbcy6wl0cirq4whgm1sw6ahwj227j-chicken-4.13.0/include/chicken/chicken.h:828:36: note: expanded from macro &#x27;C_UWORD_MAX&#x27;
  828 | # define C_UWORD_MAX               ULONG_MAX
      |                                    ^
/nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/resource-root/include/limits.h:65:37: note: expanded from macro &#x27;ULONG_MAX&#x27;
   65 | #define ULONG_MAX (__LONG_MAX__ *2UL+1UL)
      |                                     ^
/nix/store/5d4pbcy6wl0cirq4whgm1sw6ahwj227j-chicken-4.13.0/include/chicken/chicken.h:1055:38: note: expanded from macro &#x27;C_mk_bool&#x27;
 1055 | #define C_mk_bool(x)               ((x) ? C_SCHEME_TRUE : C_SCHEME_FALSE)
      |                                      ^
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 95 packages failed to build:

- acl2
- alive2
- boogie (dotnetPackages.Boogie)
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dafny
- exo
- exo.dist
- ghidra-extensions.kaiju
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.copilot
- haskellPackages.copilot-language
- haskellPackages.copilot-libraries
- haskellPackages.copilot-theorem
- haskellPackages.copilot.doc
- haskellPackages.hasmtlib
- haskellPackages.hasmtlib.doc
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.liquid-fixpoint
- haskellPackages.liquid-fixpoint.doc
- haskellPackages.liquidhaskell
- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell-boot.doc
- haskellPackages.liquidhaskell.doc
- haskellPackages.rest-rewrite
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- key
- ocamlPackages.opam-client
- ocamlPackages.oui
- ocamlPackages.smtml
- ocamlPackages.symex
- ocamlPackages_latest.opam-client
- ocamlPackages_latest.opam-solver
- ocamlPackages_latest.oui
- ocamlPackages_latest.smtml
- ocamlPackages_latest.symex
- pony-corral
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.deal
- python313Packages.icontract
- python313Packages.luna-soc
- python313Packages.luna-usb
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.bap
- python314Packages.bap.dist
- python314Packages.claripy
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist
- python314Packages.luna-soc
- python314Packages.luna-usb
- python314Packages.model-checker
- python314Packages.model-checker.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- sail-riscv
- sby
- simbaplusplus
- ugarit
- z3-tptp

  :white_check_mark: 32 packages built:

- circt
- circt.dev
- circt.lib
- haskellPackages.copilot-language.doc
- haskellPackages.copilot-libraries.doc
- haskellPackages.copilot-theorem.doc
- haskellPackages.smtlib-backends-process.doc
- ocamlPackages.opam-solver
- ocamlPackages.z3
- ocamlPackages_latest.z3
- ponyc
- python313Packages.amaranth
- python313Packages.amaranth.dist
- python313Packages.angr.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract.dist
- python313Packages.luna-soc.dist
- python313Packages.luna-usb.dist
- z3.python (python313Packages.z3-solver)
- python314Packages.amaranth.dist
- python314Packages.angr.dist
- python314Packages.claripy.dist
- python314Packages.luna-soc.dist
- python314Packages.luna-usb.dist
- python314Packages.z3-solver (python314Packages.z3-solver.dev, python314Packages.z3-solver.lib, python314Packages.z3-solver.python)
- z3
- z3.dev
- z3.lib

---

Error logs: `aarch64-darwin`

haskellPackages.copilot-language
<pre>Warning: Copilot.Language.Operators.Struct: could not find link destinations for:
        - Copilot.Language.Operators.Struct.ProjectionS
        - Copilot.Language.Operators.Array.ProjectionA
Warning: Copilot.Language.Operators.Propositional: could not find link destinations for:
        - Copilot.Language.Operators.Propositional.Negatable
Warning: Copilot.Language.Operators.Array: could not find link destinations for:
        - Copilot.Language.Operators.Array.ProjectionA
Warning: Copilot.Language: could not find link destinations for:
        - Copilot.Language.Operators.Array.ProjectionA
Documentation created: dist/doc/html/copilot-language/,
dist/doc/html/copilot-language/copilot-language.txt
Preprocessing test suite &#x27;unit-tests&#x27; for copilot-language-4.5.1...
Running phase: installPhase
Installing library in /nix/store/40dd4ph2m0s2dz9vic915spbvyy7k3pp-copilot-language-4.5.1/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3-73f4/copilot-language-4.5.1-67X4XhF2ThA5UJuf2jP5uC
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-4078-3468867104/ in /nix/store/40dd4ph2m0s2dz9vic915spbvyy7k3pp-copilot-language-4.5.1...
patching script interpreter paths in /nix/store/40dd4ph2m0s2dz9vic915spbvyy7k3pp-copilot-language-4.5.1
stripping (with command strip and flags -S) in  /nix/store/40dd4ph2m0s2dz9vic915spbvyy7k3pp-copilot-language-4.5.1/lib
checking for references to /nix/var/nix/builds/nix-4078-3468867104/ in /nix/store/nvm1rbardfvf1kzl2yhr92wn3ngpzl35-copilot-language-4.5.1-doc...
patching script interpreter paths in /nix/store/nvm1rbardfvf1kzl2yhr92wn3ngpzl35-copilot-language-4.5.1-doc</pre>

haskellPackages.copilot-libraries
<pre> 100% (  6 /  6) in &#x27;Copilot.Library.LTL&#x27;
 100% (  3 /  3) in &#x27;Copilot.Library.Voting&#x27;
 100% (  9 /  9) in &#x27;Copilot.Library.Libraries&#x27;
Warning: Copilot.Library.Clocks: could not find link destinations for:
        - Copilot.Library.Clocks.Phase
        - Copilot.Library.Clocks.Period
Warning: Copilot.Library.RegExp: could not find link destinations for:
        - Copilot.Library.RegExp.StreamName
        - Copilot.Library.RegExp.SymbolParser
Documentation created: dist/doc/html/copilot-libraries/,
dist/doc/html/copilot-libraries/copilot-libraries.txt
Preprocessing test suite &#x27;unit-tests&#x27; for copilot-libraries-4.5.1...
Running phase: installPhase
Installing library in /nix/store/6axlsi3vkwpy8w642wvrhjwxs6hvkap4-copilot-libraries-4.5.1/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3-73f4/copilot-libraries-4.5.1-1X5yON0bnWd9l1qPG7Qwvr
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-70997-3939617235/ in /nix/store/6axlsi3vkwpy8w642wvrhjwxs6hvkap4-copilot-libraries-4.5.1...
patching script interpreter paths in /nix/store/6axlsi3vkwpy8w642wvrhjwxs6hvkap4-copilot-libraries-4.5.1
stripping (with command strip and flags -S) in  /nix/store/6axlsi3vkwpy8w642wvrhjwxs6hvkap4-copilot-libraries-4.5.1/lib
checking for references to /nix/var/nix/builds/nix-70997-3939617235/ in /nix/store/h2y6jmf9qvdgc7n1iy784hrs9vzrjbcd-copilot-libraries-4.5.1-doc...
patching script interpreter paths in /nix/store/h2y6jmf9qvdgc7n1iy784hrs9vzrjbcd-copilot-libraries-4.5.1-doc</pre>

haskellPackages.copilot-theorem
<pre>        - Copilot.Theorem.Prover.Backend.push
        - Copilot.Theorem.Prover.Backend.pop
        - Copilot.Theorem.Prover.Backend.checkSat
        - Copilot.Theorem.Prover.Backend.setLogic
        - Copilot.Theorem.Prover.Backend.declFun
        - Copilot.Theorem.Prover.Backend.assert
Warning: Copilot.Theorem.Kind2: could not find link destinations for:
        - Copilot.Theorem.TransSys.Spec.TransSys
        - Copilot.Theorem.TransSys.Spec.PropId
Documentation created: dist/doc/html/copilot-theorem/,
dist/doc/html/copilot-theorem/copilot-theorem.txt
Preprocessing test suite &#x27;unit-tests&#x27; for copilot-theorem-4.5.1...
Running phase: installPhase
Installing library in /nix/store/3m1vdvqgfx65h06hvjcp2kjkfj6shpzx-copilot-theorem-4.5.1/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3-73f4/copilot-theorem-4.5.1-8hiNtGtxHOvLJEYZYY7WMO
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-95655-2317452863/ in /nix/store/3m1vdvqgfx65h06hvjcp2kjkfj6shpzx-copilot-theorem-4.5.1...
patching script interpreter paths in /nix/store/3m1vdvqgfx65h06hvjcp2kjkfj6shpzx-copilot-theorem-4.5.1
stripping (with command strip and flags -S) in  /nix/store/3m1vdvqgfx65h06hvjcp2kjkfj6shpzx-copilot-theorem-4.5.1/lib
checking for references to /nix/var/nix/builds/nix-95655-2317452863/ in /nix/store/sbpxbakswi0g00wyfja518qvcdsg2x2b-copilot-theorem-4.5.1-doc...
patching script interpreter paths in /nix/store/sbpxbakswi0g00wyfja518qvcdsg2x2b-copilot-theorem-4.5.1-doc</pre>

haskellPackages.rest-rewrite
<pre>Running Arith5... Passed
Running Arith5.1... Passed
Running Arith5.2... Passed
Running Arith7... Passed
Running test suite: CompleteLPO
Running CompleteDiverges... Passed
Running Complete1... Passed
Running EvalComplete2... Passed
Running Complete2... Passed
Test suite test-rest: PASS
Test suite logged to: dist/test/rest-rewrite-0.4.5-test-rest.log
2 of 2 test suites (2 of 2 test cases) passed.
Running phase: haddockPhase
Running phase: installPhase
Installing library in /nix/store/j7rbjv467hp574biar0spvm124yjxv1i-rest-rewrite-0.4.5/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3-73f4/rest-rewrite-0.4.5-FD5diI4gSWK5Z0oyN5Znmi
Installing internal library testlib in /nix/store/j7rbjv467hp574biar0spvm124yjxv1i-rest-rewrite-0.4.5/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3-73f4/rest-rewrite-0.4.5-D1NLKeuPz5qEOdkmSUVMU7-testlib
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-88264-3474399764/ in /nix/store/j7rbjv467hp574biar0spvm124yjxv1i-rest-rewrite-0.4.5...
patching script interpreter paths in /nix/store/j7rbjv467hp574biar0spvm124yjxv1i-rest-rewrite-0.4.5
stripping (with command strip and flags -S) in  /nix/store/j7rbjv467hp574biar0spvm124yjxv1i-rest-rewrite-0.4.5/lib</pre>

haskellPackages.smtlib-backends-process
<pre>Preprocessing library for smtlib-backends-process-0.3...
Running Haddock on library for smtlib-backends-process-0.3...
[1 of 1] Compiling SMTLIB.Backends.Process ( src/SMTLIB/Backends/Process.hs, nothing )
Haddock coverage:
  66% (  6 /  9) in &#x27;SMTLIB.Backends.Process&#x27;
  Missing documentation for:
    Config (src/SMTLIB/Backends/Process.hs:33)
    Handle (src/SMTLIB/Backends/Process.hs:48)
    StdStream
Documentation created: dist/doc/html/smtlib-backends-process/,
dist/doc/html/smtlib-backends-process/smtlib-backends-process.txt
Preprocessing test suite &#x27;test&#x27; for smtlib-backends-process-0.3...
Running phase: installPhase
Installing library in /nix/store/ggn8fjl8fzafwllmcsaiy60mhizz0x7a-smtlib-backends-process-0.3/lib/ghc-9.10.3/lib/aarch64-osx-ghc-9.10.3-73f4/smtlib-backends-process-0.3-54T2o0lcldP8xzHIOfNEzy
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-62591-1411171243/ in /nix/store/ggn8fjl8fzafwllmcsaiy60mhizz0x7a-smtlib-backends-process-0.3...
patching script interpreter paths in /nix/store/ggn8fjl8fzafwllmcsaiy60mhizz0x7a-smtlib-backends-process-0.3
stripping (with command strip and flags -S) in  /nix/store/ggn8fjl8fzafwllmcsaiy60mhizz0x7a-smtlib-backends-process-0.3/lib
checking for references to /nix/var/nix/builds/nix-62591-1411171243/ in /nix/store/qyzjsmjrbdm53x5lh7h4swha3b6xiakp-smtlib-backends-process-0.3-doc...
patching script interpreter paths in /nix/store/qyzjsmjrbdm53x5lh7h4swha3b6xiakp-smtlib-backends-process-0.3-doc</pre>

ocamlPackages.opam-client
<pre>config.status: creating src/core/c-flags.sexp

Opam will be built WITH its default built-in solver

Executables will be installed in /nix/store/8ybfzrvpg148mz555c7jl967163k7gy4-ocaml5.3.0-opam-client-2.5.0/bin
Manual pages will be installed in /nix/store/8ybfzrvpg148mz555c7jl967163k7gy4-ocaml5.3.0-opam-client-2.5.0/share/man
Running phase: buildPhase
Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: installPhase
Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-81627-1852739979/ in /nix/store/8ybfzrvpg148mz555c7jl967163k7gy4-ocaml5.3.0-opam-client-2.5.0...
patching script interpreter paths in /nix/store/8ybfzrvpg148mz555c7jl967163k7gy4-ocaml5.3.0-opam-client-2.5.0
stripping (with command strip and flags -S) in  /nix/store/8ybfzrvpg148mz555c7jl967163k7gy4-ocaml5.3.0-opam-client-2.5.0/lib</pre>

ocamlPackages.smtml
<pre>unpacking source archive /nix/store/f0wwg462k8fknlfd4gmhq0fagh6y7m7i-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: installPhase
Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-79519-3673251790/ in /nix/store/isscs4hcnanlbl4cyg9z1k53ralh11a7-ocaml5.3.0-smtml-0.20.0...
patching script interpreter paths in /nix/store/isscs4hcnanlbl4cyg9z1k53ralh11a7-ocaml5.3.0-smtml-0.20.0
stripping (with command strip and flags -S) in  /nix/store/isscs4hcnanlbl4cyg9z1k53ralh11a7-ocaml5.3.0-smtml-0.20.0/lib /nix/store/isscs4hcnanlbl4cyg9z1k53ralh11a7-ocaml5.3.0-smtml-0.20.0/bin</pre>

ocamlPackages_latest.opam-client
<pre>config.status: creating src/core/c-flags.sexp

Opam will be built WITH its default built-in solver

Executables will be installed in /nix/store/4j2v4g5l9pp0gjhv50800zs8fs7349yl-ocaml5.4.0-opam-client-2.5.0/bin
Manual pages will be installed in /nix/store/4j2v4g5l9pp0gjhv50800zs8fs7349yl-ocaml5.4.0-opam-client-2.5.0/share/man
Running phase: buildPhase
Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: installPhase
Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-81974-221944704/ in /nix/store/4j2v4g5l9pp0gjhv50800zs8fs7349yl-ocaml5.4.0-opam-client-2.5.0...
patching script interpreter paths in /nix/store/4j2v4g5l9pp0gjhv50800zs8fs7349yl-ocaml5.4.0-opam-client-2.5.0
stripping (with command strip and flags -S) in  /nix/store/4j2v4g5l9pp0gjhv50800zs8fs7349yl-ocaml5.4.0-opam-client-2.5.0/lib</pre>

ocamlPackages_latest.opam-solver
<pre>Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-79791-1826341003/ in /nix/store/pk9w3n1s0hlyv5s68qz9qcn6spvv2a7f-ocaml5.4.0-opam-solver-2.5.0...
/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh: line 39: 80790 Done                       find &quot;$dir&quot; -type f -not -path &#x27;*/.build-id/*&#x27; -print0
     80791 Segmentation fault: 11     | while IFS= read -r -d &#x27;&#x27; file; do
    if isELF &quot;$file&quot;; then
        printf &#x27;%s\0&#x27; &quot;$file&quot; 1&gt;&amp;3;
    else
        if isScript &quot;$file&quot;; then
            filename=${file##*/}; dir=${file%/*}; if [ -e &quot;$dir/.$filename-wrapped&quot; ]; then
                printf &#x27;%s\0&#x27; &quot;$file&quot; 1&gt;&amp;4;
            fi;
        fi;
    fi;
done
patching script interpreter paths in /nix/store/pk9w3n1s0hlyv5s68qz9qcn6spvv2a7f-ocaml5.4.0-opam-solver-2.5.0
stripping (with command strip and flags -S) in  /nix/store/pk9w3n1s0hlyv5s68qz9qcn6spvv2a7f-ocaml5.4.0-opam-solver-2.5.0/lib</pre>

ocamlPackages_latest.smtml
<pre>unpacking source archive /nix/store/f0wwg462k8fknlfd4gmhq0fagh6y7m7i-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: installPhase
Warning: Cache directories could not be created: Read-only file system;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-24271-3913386281/ in /nix/store/9b4llr0apn9kl9d2ghzzyfv32b01mb4y-ocaml5.4.0-smtml-0.20.0...
patching script interpreter paths in /nix/store/9b4llr0apn9kl9d2ghzzyfv32b01mb4y-ocaml5.4.0-smtml-0.20.0
stripping (with command strip and flags -S) in  /nix/store/9b4llr0apn9kl9d2ghzzyfv32b01mb4y-ocaml5.4.0-smtml-0.20.0/lib /nix/store/9b4llr0apn9kl9d2ghzzyfv32b01mb4y-ocaml5.4.0-smtml-0.20.0/bin</pre>

python313Packages.angr
<pre>Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-96497-3489299605/ in /nix/store/6hv11ryzji26fv3fy7602f22wcz686ih-python3.13-angr-9.2.154...
patching script interpreter paths in /nix/store/6hv11ryzji26fv3fy7602f22wcz686ih-python3.13-angr-9.2.154
stripping (with command strip and flags -S) in  /nix/store/6hv11ryzji26fv3fy7602f22wcz686ih-python3.13-angr-9.2.154/lib /nix/store/6hv11ryzji26fv3fy7602f22wcz686ih-python3.13-angr-9.2.154/bin
checking for references to /nix/var/nix/builds/nix-96497-3489299605/ in /nix/store/hy7paavk8nmg5jn05vrr4bnif3f73z2p-python3.13-angr-9.2.154-dist...
patching script interpreter paths in /nix/store/hy7paavk8nmg5jn05vrr4bnif3f73z2p-python3.13-angr-9.2.154-dist
Rewriting #!/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13 to #!/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11
wrapping `/nix/store/6hv11ryzji26fv3fy7602f22wcz686ih-python3.13-angr-9.2.154/bin/angr&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 57 seconds
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: angr claripy cle pyvex archinfo</pre>

python313Packages.deal
<pre>tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            def f(self):\n                1/0\n        ---\n        class A:\n            @deal.raises(ZeroDivisionError)\n            def f(self):\n                1/0\n    ]
tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @property\n            def f(self):\n                1/0\n        ---\n        class A:\n            @property  # type: ignore[misc]\n            @deal.raises(ZeroDivisionError)\n            def f(self):\n                1/0\n    ]
tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @property\n            @deal.safe\n            def f(self):\n                pass\n        ---\n        class A:\n            @property\n            @deal.safe\n            def f(self):\n                pass\n    ]
tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @staticmethod\n            def f(self):\n                1/0\n        ---\n        class A:\n            @deal.raises(ZeroDivisionError)\n            @staticmethod\n            def f(self):\n                1/0\n    ]
tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @unknown(\n                hi,\n            )\n            def f(self):\n                1/0\n        ---\n        class A:\n            @deal.raises(ZeroDivisionError)\n            @unknown(\n                hi,\n            )\n            def f(self):\n                1/0\n    ]
  /nix/var/nix/builds/nix-71521-106235044/source/deal/linter/_func.py:129: DeprecationWarning: importing &#x27;FunctionDef&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if isinstance(stmt, astroid.FunctionDef):

tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @property\n            def f(self):\n                1/0\n        ---\n        class A:\n            @property  # type: ignore[misc]\n            @deal.raises(ZeroDivisionError)\n            def f(self):\n                1/0\n    ]
tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @property\n            @deal.safe\n            def f(self):\n                pass\n        ---\n        class A:\n            @property\n            @deal.safe\n            def f(self):\n                pass\n    ]
tests/test_linter/test_transformer.py::test_transformer_raises[\n        class A:\n            @staticmethod\n            def f(self):\n                1/0\n        ---\n        class A:\n            @deal.raises(ZeroDivisionError)\n            @staticmethod\n            def f(self):\n                1/0\n    ]
tests/test_linter/test_transformer.py::test_transformer_pure[\n        @property\n        def f():\n            return 1\n        ---\n        @property  # type: ignore[misc]\n        @deal.pure\n        def f():\n            return 1\n    ]
  /nix/var/nix/builds/nix-71521-106235044/source/deal/linter/_extractors/contracts.py:84: DeprecationWarning: importing &#x27;AssignName&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if not isinstance(expr, astroid.AssignName):  # pragma: no cover

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======== 960 passed, 1 skipped, 44 deselected, 6380 warnings in 14.75s =========
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

python313Packages.icontract
<pre>tests_3_8/async/test_invariant.py ..                                     [ 90%]
tests_3_8/async/test_postcondition.py ...............                    [ 94%]
tests_3_8/async/test_precondition.py .......                             [ 96%]
tests_3_8/async/test_recursion.py ....                                   [ 97%]
tests_3_8/test_error.py .                                                [ 98%]
tests_3_8/test_invariant.py ..                                           [ 98%]
tests_3_8/test_represent.py .                                            [ 98%]
tests_with_others/test_deal.py ..                                        [ 99%]
tests_with_others/test_dpcontracts.py ..                                 [100%]

=============================== warnings summary ===============================
../../../../../store/wdm26fa90hcmfs98pb402b0q9nlqg567-python3.13-astor-0.8.1-unstable-2024-03-30/lib/python3.13/site-packages/astor/op_util.py:92
  /nix/store/wdm26fa90hcmfs98pb402b0q9nlqg567-python3.13-astor-0.8.1-unstable-2024-03-30/lib/python3.13/site-packages/astor/op_util.py:92: DeprecationWarning: ast.Num is deprecated and will be removed in Python 3.14; use ast.Constant instead
    precedence_data = dict((getattr(ast, x, None), z) for x, y, z in op_data)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========== 363 passed, 3 skipped, 2 deselected, 1 warning in 3.30s ============
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

python313Packages.luna-soc
<pre>Running phase: installPhase
Executing pypaInstallPhase
Successfully installed luna_soc-0.3.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-71059-3732512253/ in /nix/store/nndhd7bsa8xnbbnhddd3fpr473c2hgxv-python3.13-luna-soc-0.3.2...
patching script interpreter paths in /nix/store/nndhd7bsa8xnbbnhddd3fpr473c2hgxv-python3.13-luna-soc-0.3.2
stripping (with command strip and flags -S) in  /nix/store/nndhd7bsa8xnbbnhddd3fpr473c2hgxv-python3.13-luna-soc-0.3.2/lib
checking for references to /nix/var/nix/builds/nix-71059-3732512253/ in /nix/store/ir8b9snqpfxckjn4r4b060i7m0p1xmqd-python3.13-luna-soc-0.3.2-dist...
patching script interpreter paths in /nix/store/ir8b9snqpfxckjn4r4b060i7m0p1xmqd-python3.13-luna-soc-0.3.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: luna_soc</pre>

python313Packages.luna-usb
<pre>tests/test_usb3_scrambling.py: 1 warning
tests/test_usb_stream.py: 1 warning
  /nix/var/nix/builds/nix-85379-3968074707/source/luna/gateware/test/utils.py:39: DeprecationWarning: The `add_sync_process` method is deprecated per RFC 27. Use `add_process` or `add_testbench` instead.
    self.sim.add_sync_process(test_case, domain=domain)

tests/test_usb2_device.py::FullDeviceTest::test_enumeration
tests/test_usb2_device.py::LongDescriptorTest::test_descriptor_zlp
tests/test_usb2_device.py::LongDescriptorTest::test_long_descriptor
  /nix/var/nix/builds/nix-85379-3968074707/source/luna/gateware/usb/usb2/device.py:387: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    reset_sequencer.low_speed_only   .eq(self.low_speed_only &amp; ~self.always_fs),

tests/test_usb2_packet.py::USBInterpacketTimerTest::test_resets_and_delays
  /nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/unittest/case.py:707: DeprecationWarning: It is deprecated to return a value that is not None from a test case (&lt;bound method USBInterpacketTimerTest.test_resets_and_delays of &lt;tests.test_usb2_packet.USBInterpacketTimerTest testMethod=test_resets_and_delays&gt;&gt;)
    return self.run(*args, **kwds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================= 93 passed, 134 warnings in 6.26s =======================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

python314Packages.amaranth
<pre>  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/test_lib_wiring.py::ComponentMetadataTestCase::test_as_json
  /nix/var/nix/builds/nix-82647-3247372450/source/tests/test_lib_stream.py:134: UnusedElaboratable: &lt;amaranth.lib.fifo.SyncFIFOBuffered object at 0x10c275590&gt; created but never used
    queue = fifo.SyncFIFOBuffered(width=4, depth=16)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/test_sim.py::SimulatorIntegrationTestCase::test_add_testbench_wrong_coroutine
  /nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/traceback.py:271: RuntimeWarning: coroutine &#x27;SimulatorIntegrationTestCase.test_add_testbench_wrong_coroutine.&lt;locals&gt;.testbench&#x27; was never awaited
    tb.tb_frame.clear()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=============== 1149 passed, 2 deselected, 3 warnings in 10.76s ================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

python314Packages.angr
<pre>Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-81332-359326587/ in /nix/store/b56p3ncc3jcqxx5clvwb5bgj5y479v8d-python3.14-angr-9.2.154...
patching script interpreter paths in /nix/store/b56p3ncc3jcqxx5clvwb5bgj5y479v8d-python3.14-angr-9.2.154
stripping (with command strip and flags -S) in  /nix/store/b56p3ncc3jcqxx5clvwb5bgj5y479v8d-python3.14-angr-9.2.154/lib /nix/store/b56p3ncc3jcqxx5clvwb5bgj5y479v8d-python3.14-angr-9.2.154/bin
checking for references to /nix/var/nix/builds/nix-81332-359326587/ in /nix/store/9sqmhz558a2hs3w65q1vc6x67rds099i-python3.14-angr-9.2.154-dist...
patching script interpreter paths in /nix/store/9sqmhz558a2hs3w65q1vc6x67rds099i-python3.14-angr-9.2.154-dist
Rewriting #!/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/bin/python3.14 to #!/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2
wrapping `/nix/store/b56p3ncc3jcqxx5clvwb5bgj5y479v8d-python3.14-angr-9.2.154/bin/angr&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 48 seconds
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: angr claripy cle pyvex archinfo</pre>

python314Packages.claripy
<pre>tests/test_fp.py .......                                                 [ 19%]
tests/test_merging.py ...                                                [ 20%]
tests/test_regressions.py .                                              [ 21%]
tests/test_replacements.py ...                                           [ 21%]
tests/test_serial.py ...                                                 [ 22%]
tests/test_simplify.py ...............                                   [ 27%]
tests/test_smart_join.py .                                               [ 27%]
tests/test_solver.py ................................................... [ 43%]
................                                                         [ 48%]
tests/test_strided_intervals.py ........................................ [ 60%]
......                                                                   [ 62%]
tests/test_strings.py ......s..................                          [ 70%]
tests/test_vsa.py ...................................................... [ 87%]
...................................                                      [ 98%]
tests/test_z3.py ......                                                  [100%]

======================== 322 passed, 1 skipped in 9.23s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

python314Packages.deal-solver
<pre>tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /nix/var/nix/builds/nix-16486-924256162/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
 Regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
 Input: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
=============== 4 failed, 6587 passed, 17753 warnings in 26.03s ================</pre>

python314Packages.luna-soc
<pre>Running phase: installPhase
Executing pypaInstallPhase
Successfully installed luna_soc-0.3.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-16424-3368846947/ in /nix/store/c8ljlf4v5v78dfckzgp9yz19wmsf3yd3-python3.14-luna-soc-0.3.2...
patching script interpreter paths in /nix/store/c8ljlf4v5v78dfckzgp9yz19wmsf3yd3-python3.14-luna-soc-0.3.2
stripping (with command strip and flags -S) in  /nix/store/c8ljlf4v5v78dfckzgp9yz19wmsf3yd3-python3.14-luna-soc-0.3.2/lib
checking for references to /nix/var/nix/builds/nix-16424-3368846947/ in /nix/store/bady3x4ggm1k7645vgk4hb25pxc4kgip-python3.14-luna-soc-0.3.2-dist...
patching script interpreter paths in /nix/store/bady3x4ggm1k7645vgk4hb25pxc4kgip-python3.14-luna-soc-0.3.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: luna_soc</pre>

python314Packages.luna-usb
<pre>tests/test_usb3_scrambling.py: 1 warning
tests/test_usb_stream.py: 1 warning
  /nix/var/nix/builds/nix-64215-580821318/source/luna/gateware/test/utils.py:39: DeprecationWarning: The `add_sync_process` method is deprecated per RFC 27. Use `add_process` or `add_testbench` instead.
    self.sim.add_sync_process(test_case, domain=domain)

tests/test_usb2_device.py::FullDeviceTest::test_enumeration
tests/test_usb2_device.py::LongDescriptorTest::test_descriptor_zlp
tests/test_usb2_device.py::LongDescriptorTest::test_long_descriptor
  /nix/var/nix/builds/nix-64215-580821318/source/luna/gateware/usb/usb2/device.py:387: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    reset_sequencer.low_speed_only   .eq(self.low_speed_only &amp; ~self.always_fs),

tests/test_usb2_packet.py::USBInterpacketTimerTest::test_resets_and_delays
  /nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/unittest/case.py:725: DeprecationWarning: It is deprecated to return a value that is not None from a test case (&lt;bound method USBInterpacketTimerTest.test_resets_and_delays of &lt;tests.test_usb2_packet.USBInterpacketTimerTest testMethod=test_resets_and_delays&gt;&gt; returned &#x27;generator&#x27;)
    return self.run(*args, **kwds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================= 93 passed, 134 warnings in 6.11s =======================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

sby
<pre>SBY  4:36:16 [divider_small] engine_0.basecase: finished (returncode=0)
SBY  4:36:16 [divider_small] engine_0.basecase: Status returned by engine for basecase: pass
SBY  4:36:17 [divider_small] engine_0.induction: ##   0:00:01  Temporal induction successful.
SBY  4:36:17 [divider_small] engine_0.induction: ##   0:00:01  Status: passed
SBY  4:36:17 [divider_small] engine_0.induction: finished (returncode=0)
SBY  4:36:17 [divider_small] engine_0.induction: Status returned by engine for induction: pass
SBY  4:36:17 [divider_small] summary: Elapsed clock time [H:MM:SS (secs)]: 0:00:02 (2)
SBY  4:36:17 [divider_small] summary: Elapsed process time [H:MM:SS (secs)]: 0:00:03 (3)
SBY  4:36:17 [divider_small] summary: engine_0 (smtbmc) returned pass for basecase
SBY  4:36:17 [divider_small] summary: engine_0 (smtbmc) returned pass for induction
SBY  4:36:17 [divider_small] summary: engine_0 did not produce any traces
SBY  4:36:17 [divider_small] summary: successful proof by k-induction.
SBY  4:36:17 [divider_small] DONE (PASS, rc=0)
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-17568-2388732384/source/tests&#x27;
checkPhase completed in 1 minutes 50 seconds
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-17568-2388732384/ in /nix/store/hpj7hxzvl5h1504g9hr95g51a5r9jzza-sby-0.61...
patching script interpreter paths in /nix/store/hpj7hxzvl5h1504g9hr95g51a5r9jzza-sby-0.61
stripping (with command strip and flags -S) in  /nix/store/hpj7hxzvl5h1504g9hr95g51a5r9jzza-sby-0.61/bin</pre>

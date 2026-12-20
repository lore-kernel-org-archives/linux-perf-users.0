Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734803;
	b=AUeAVAu59ueGVycQtnFn4ESV2Lqbu4yGcpSSRkaozEwwI3N0q6gn+s0zsTg9WYV4JqNw
	 f5XdXyyR/i3WFpTZn4b1ntqKIwHIb1QIT0tpcRDwTOuv02vdf2urPPXEfVeaBLrlgppg7
	 wNOhYdPux/hrHOxrrGXHpkFqvKgshCiiAIZTx0J99eW0ZPNWHbDvttgDwYxRR1LSCkLv8
	 jrjoxGbVYCpI/0QbCgCIrWdzP98d75wEWccBDQvKJ/gZU/x24ywKMqKpfEjB1/43R/dDr
	 29ncknIqgINpUJTVYsZoIzcFkrVxmsrdB9DxG4d0CGHv2XkQWe0R8CUeqbbhvIRShng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734803;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zz2DrqRs69sMUU7GktcZZgj+hIqPAyCoxakw5Jd43eY=;
	b=Jr0uz8SH+aq3euecIGnNosuy1mBVXYSCBIPVtbr552svDuR8vOYlLey048mkrcUchakA
	 hLQAfBoKQ4VMRzSK88tfIrvIgAzyhJe3CB2XOjoS9iME5+9Sh3oMRATb1TlKrgSfq3+2w
	 4SaPADTfCFrvvP159QYt8QAtaitYq1aTmxrBqa5PLxP6gqr6TnzpGJjDd6Dn49ud77Z8q
	 6aZDVTC7wELXQBOG2ce/U2xRzpzIK29B7UM1Vzj9ga4HSR6I8SHHxHiDgInDWNaEDjkFk
	 o8FrSmCrYk0xdUgtld9hRax1YGf5iA+yffHNS4G7B8ZHSq2R+dhuhzy6AKH2X7C32uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jChf7cP1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9927606A31A;
	Sun, 20 Dec 2026 02:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jChf7cP1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 737501F000D9;
	Sun, 20 Dec 2026 02:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734803;
	bh=zz2DrqRs69sMUU7GktcZZgj+hIqPAyCoxakw5Jd43eY=;
	h=From:To:Cc:Subject:Date;
	b=jChf7cP1H/Q2DHDTTmBH0CRTRQMAeDWUb3NZvgREmXtm2YSaZgoF0n975mz7/5OLS
	 q0pHSJs8I8mGN5g4BMBSMdgn+2ppQFwbkZvgfH63B8Odl8W81IeP9lFh/ib549UoTl
	 F+TmAMqIUf8LpPj6B9r+UpXNfI/mnhReU0d1lcozRUVJHzP5+ywuldoBm/t63tOaOD
	 j6atU1PyPbv87okChaZvm7Nq67Bw0dvEkU0vnDRtTGCGR6aQXE4XaIFD+VzVqAwblb
	 1lgrNiBzDHG81KIGYik05IM2wplFcjbVP5evYDtPbc6SlRfPhnQEXAVhJqKiV6+EBn
	 wpQbialFaSydQ==
From: Sasha Levin <sashal@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	linux-kbuild@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/9] kbuild: build the userspace tools in tools/ with the kernel
Date: Sat, 19 Dec 2026 21:46:31 -0500
Message-ID: <20261220024640.1480089-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The userspace programs under tools/ are disconnected from the rest of the
kernel's build system. Each has its own makefiles and build framework, and
"make" never builds them: apart from the few host tools the build itself needs,
such as objtool and resolve_btfids, nothing under tools/ is compiled as part of
a kernel build.

That makes them easy to break. Most people, and most of the build bots, check a
change with "make allmodconfig && make", which doesn't cover tools/ at all. A
change that breaks a tool passes every build check and is only noticed when
someone happens to build that tool by hand, often much later.

We keep seeing this in tools/testing/: selftests that stop building after a
change elsewhere in the tree, or after a backport to a stable tree, and stay
broken until someone tries to build them. Others brought up the same concern at
LPC.

This series lets the kernel build also build the tools it is configured for:

- tools/Kconfig adds a "Build userspace tools from tools/" menu
  (CONFIG_TOOLS_BUILD) with one entry per tool and per selftests
  directory, so .config records what gets built, and a tool that breaks
  can be turned off on its own.

- "make tools_build" builds the selected tools for the target, each with
  its own build system as it is built standalone, into tools-build/ in
  the object tree.

- With CONFIG_TOOLS_BUILD=y, "make all" builds them too. allmodconfig
  and allyesconfig enable every entry that applies to the target when
  the compiler can link glibc programs for it (currently x86_64 and
  arm64), so the usual build test catches tools breakage. Other
  toolchains are unaffected, as are "make vmlinux", "make modules" and
  external module builds.

This is useful beyond build testing: the tools are built for the same
target, from the same tree, as the kernel they go with.

tools/ does not become part of Kbuild with this. Every tool is still built
by its own makefile, tools_build only runs "make -C tools/<dir>" for the
directories enabled in Kconfig, and nothing in the kernel build uses the
result. The "make all" hook is the last patch, and the rest of the series
does not depend on it.

The first two patches are selftests fixes that were posted on their own
[1] [2] and are not in mainline yet. Without the first, most selftests fail
to build in tools_build. Without the second, "make -s" still prints a line
for every selftest program it compiles. They are included so that the
series applies to mainline as it is.

I used LLM coding assistants to write and review these patches. I reviewed
and tested every change.

Changes in v5:
- Rebase onto v7.4-rc7.
- 1/9, 2/9: New in this series. The two selftests lib.mk patches it
  needs, so that it no longer has prerequisites.
- 4/9 (was 2/7): Collect what each tool prints on stderr and show it
  when the tools are built, one tool after the other, below a line
  naming the tool's directory. Compilers running in parallel no longer
  write into each other's warnings, and it is clear which tool a file
  name belongs to (Nathan). Build the tools with --output-sync=target
  on GNU make 4.4 and later. Name the tool's directory in the failure
  message.
- 5/9 (was 3/7): Move the comment that describes MINIMAL=1, so that the
  patch does not conflict with perf-tools-next.
- 6/9 (was 4/7): perf can only be built without MINIMAL=1 when Kconfig
  also finds a python-config whose Python is 3.9 or later on the build
  machine, as jevents does not build without one. Follow the change to
  the build macro in 4/9.
- 7/9 (was 5/7): Follow the change to the build macro in 4/9.
- 9/9 (was 6/7): Moved to the end of the series, together with the
  mentions of "make all" in the Kconfig help text and in
  tools/Makefile.kbuild.

Changes in v4:
- 2/7: Check for glibc with the 64-bit flag that CC_CAN_LINK uses, so a
  compiler that defaults to 32-bit is not taken for one without glibc.
  Rebuild a tool when the compiler changes. The rebuild check only
  looks at files, not at directories.
- 4/7: perf can only be built without MINIMAL=1 when pkg-config, libelf
  and libtraceevent are found for the target, and never with
  COMPILE_TEST, so a randconfig build does not fail over a missing
  library.
- 5/7: Keep the vDSO selftest from running "make headers" in the kernel
  build a second time. Leave the headers the kernel build generates out
  of the rebuild check, which rebuilt the vDSO and x86 selftests on
  every build in the source tree. Rebuild the selftests when a makefile
  under tools/scripts or scripts/subarch.include changes.

Changes in v3:
- Rebase onto v7.4-rc1 and drop the RFC prefix.
- 3/7: The perf-tools-next changes are in mainline now, so MINIMAL=1 sets
  NO_PYTHON_MODULE instead of NO_LIBPYTHON and also sets NO_MYPY and
  NO_PYLINT. This is the version that was posted on its own [3]. Add the
  Acked-by tags from Namhyung and Arnaldo.
- 4/7: Add Namhyung's Acked-by.
- 5/7: Add Shuah's Reviewed-by. Add entries for the selftests new in v7.4
  that build with only a C library: filesystems/configfs,
  filesystems/file_stressor, filesystems/freeze and nfsd.

Changes in v2:
- 1/7: Add Thomas's Reviewed-by.
- 2/7: Put each "depends on" condition on its own line. Allow UML: the
  tools are built for the architecture UML runs on (HEADER_ARCH), as
  their build systems do not know ARCH=um. Drop the
  PYTHONDONTWRITEBYTECODE export, as 5479e1a13b75 ("perf tools: Put
  Python bytecode in output directory") in perf-tools-next keeps perf's
  bytecode in its output directory.
- 3/7: New. Add MINIMAL=1 to perf, which turns off every optional
  feature, as Ian suggested.
- 4/7: Build perf with MINIMAL=1 instead of a list of NO_* variables.
- 5/7: As with "make kselftest-all", a selftest that fails to build no
  longer fails the build unless FORCE_TARGETS is set, and
  kselftest_deps.sh lists the libraries it needs that the compiler
  cannot link with. Also rebuild the selftests when headers under
  tools/arch change, the vDSO test when kernel headers change, and the
  x86 tests when the x86 headers they include change.

v4: https://lore.kernel.org/r/20261112195427.3411746-1-sashal@kernel.org
v3: https://lore.kernel.org/r/20261102021253.2545235-1-sashal@kernel.org
v2: https://lore.kernel.org/r/20261016143143.3613501-1-sashal@kernel.org
v1: https://lore.kernel.org/r/20261011233647.2454648-1-sashal@kernel.org

[1] https://lore.kernel.org/r/20261011223358.2327625-6-sashal@kernel.org
[2] https://lore.kernel.org/r/20261201180855.740952-3-sashal@kernel.org
[3] https://lore.kernel.org/r/20261018135321.3986899-1-sashal@kernel.org

Sasha Levin (9):
  selftests: lib.mk: define LINK.c, COMPILE.S and LINK.S when make has
    none
  selftests: lib.mk: Do not print the build steps with make -s
  kbuild: factor the userspace ABI flags out into KBUILD_USERABI
  kbuild: add "make tools_build" to build userspace tools from tools/
  perf build: Add MINIMAL=1 to build without optional features
  tools: build perf in tools_build
  tools: build kernel selftests in tools_build
  Documentation: describe building tools with the kernel
  kbuild: build the tools selected in tools/Kconfig as part of "make
    all"

 .gitignore                                 |   5 +
 Documentation/dev-tools/kselftest.rst      |   4 +
 Documentation/kbuild/kbuild.rst            |   4 +-
 Documentation/process/submit-checklist.rst |   5 +
 Makefile                                   |  25 +-
 lib/Kconfig.debug                          |   2 +
 tools/Kconfig                              | 352 +++++++++++++++++++++
 tools/Makefile.kbuild                      | 245 ++++++++++++++
 tools/perf/Makefile.config                 |   8 +-
 tools/perf/Makefile.perf                   |  42 ++-
 tools/perf/tests/make                      |   8 +-
 tools/testing/selftests/lib.mk             |  15 +-
 12 files changed, 689 insertions(+), 26 deletions(-)
 create mode 100644 tools/Kconfig
 create mode 100644 tools/Makefile.kbuild


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0


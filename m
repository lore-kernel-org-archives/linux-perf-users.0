Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734824;
	b=oPhkw+zfYMGVdDb8cqmYKgqafVS8P9ciLLxPDTTkgG2PbkHGZ1nZfKX7J0GLLBqnnAIh
	 TAy7FeHr4Vx4anWbHqW31x1VrMlhPdFLdqAnGDAPUMLILjB+Vo62oQwo0aFXpnERZC5hn
	 qiOf/zi25iCy7ETof1TjDGkdqEKs0GUOk7ze/VvQhcLPNubzYVOqSd8AM+E4V0r9bgGFO
	 /9fYvVK9VFN2+tnKUeG5IDiUxWyI4tFOg/sodiqIP6pVjNVWMFmMMrti8OLocW5wCh1ey
	 Innb1jtyhMwYkmWrqqDb0NCru9LF59MBGzNBqaNssQ3fb3r9sAED+dqLXQbg/+Nd4BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1jz7R042WPf+ica0gHNQWcKNWKk5w/RtIfPlYANH+l4=;
	b=H9JytjSxr58lRvGKhl+2s5OE+qMKj7vfRwBDt28M92DGMBgXwO1Dic33VUGXoHqBO6QR
	 CbYtzrg4cJgK68DQDbtcKMummBvjgztGOdkdJfUpa4Y2enH6+1g954yZL7l0922MXSKhg
	 JZlQ141O2NkN6f/2mL2HHoPKo4W1ZzmGga5AGVo2h5LDTWCPL874fCMhTQkOMxKbSsPsW
	 sdK1FbPMTsDrCYW/BCHnzpu/f0EvQ/P0yasfJcXxJW1w6C0bbkgNQ70w2+rpurArvQYuN
	 +OSHdezLz8adICxImIdJ2OZ5ksm7JYb+6/sbsm7lQ9Gaf4jjcWNfaTp7w8SKL1yT0rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfVTFWBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C319E606A332;
	Sun, 20 Dec 2026 02:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfVTFWBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705BE1F000DD;
	Sun, 20 Dec 2026 02:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734824;
	bh=1jz7R042WPf+ica0gHNQWcKNWKk5w/RtIfPlYANH+l4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZfVTFWBBcR9Zi7LaInxX10iEJ7ftP33Lw+iV5ni3Pgbd6UqN1rpVHJdLUizsZ3nsK
	 k4S00Wzz5aiCbLWNy8t2QhKVz2EUcrKDgtzTrg6/oBp7F5ndVfj7YydpvERzfMfScQ
	 wEfWYZsDB4QjYNP1bnkYQXnTkiB85x4N3jAHl7iTCEiCULC4o9FhefDWgGc9z1tIH0
	 joY+EV3CY7rVOEqCfAuWFdUEgREE9Nb6kFNX+EcI6VDzlrhvFOFTa7nFwMGoxL4DJU
	 Me5fW/dZKHoUYF/zBlt4jSA2RpcllkpetCly817bV1VnN2cBDtGvjRtuFuhHYAZyf8
	 yyrQyTE9kz1/Q==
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
Subject: [PATCH v5 9/9] kbuild: build the tools selected in tools/Kconfig as part of "make all"
Date: Sat, 19 Dec 2026 21:46:40 -0500
Message-ID: <20261220024640.1480089-10-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220024640.1480089-1-sashal@kernel.org>
References: <20261220024640.1480089-1-sashal@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With CONFIG_TOOLS_BUILD set, make "all" depend on tools_build, so the
selected tools are built with every kernel build, and allmodconfig and
allyesconfig builds catch changes that break them.

"make vmlinux", "make modules", single target and external module
builds are unaffected.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Makefile              | 4 ++++
 tools/Kconfig         | 7 +++++--
 tools/Makefile.kbuild | 5 +++--
 3 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/Makefile b/Makefile
index 1dabc8f79d26e..9fbdcfc7adf01 100644
--- a/Makefile
+++ b/Makefile
@@ -1651,6 +1651,10 @@ tools_build: headers
 	$(Q)$(MAKE) -f $(srctree)/tools/Makefile.kbuild; ret=$$?; \
 	$(MAKE) -f $(srctree)/tools/Makefile.kbuild __tools_report && exit $$ret
 
+ifdef CONFIG_TOOLS_BUILD
+all: tools_build
+endif
+
 # ---------------------------------------------------------------------------
 # Kernel selftest
 
diff --git a/tools/Kconfig b/tools/Kconfig
index 4188130bbfb94..5764b2992e89a 100644
--- a/tools/Kconfig
+++ b/tools/Kconfig
@@ -12,9 +12,12 @@ menuconfig TOOLS_BUILD
 	depends on TOOLS_BUILD_ABI
 	depends on TOOLS_BUILD_GLIBC
 	help
-	  Build the selected programs under tools/ for the target with
+	  Build the selected programs under tools/ for the target together
+	  with the kernel, as part of "make all", or alone with
 	  "make tools_build". Each program is built by its own build system
-	  into tools-build/ in the object tree.
+	  into tools-build/ in the object tree. The tools then always match
+	  the kernel they were built with, and a change that breaks one of
+	  them shows up in the same build that compiles the kernel.
 
 	  This needs a compiler that can link glibc programs for the target,
 	  and is currently limited to x86_64 and arm64.
diff --git a/tools/Makefile.kbuild b/tools/Makefile.kbuild
index 14a98d21d38dc..a4988bec2e738 100644
--- a/tools/Makefile.kbuild
+++ b/tools/Makefile.kbuild
@@ -1,8 +1,9 @@
 # SPDX-License-Identifier: GPL-2.0-only
 #
 # Builds the userspace programs selected in tools/Kconfig for the target.
-# Invoked by "make tools_build". Each program is built by its own build
-# system, the way it is built standalone, into $(objtree)/tools-build/.
+# Invoked by "make tools_build", which "make all" runs when CONFIG_TOOLS_BUILD
+# is set. Each program is built by its own build system, the way it is built
+# standalone, into $(objtree)/tools-build/.
 
 PHONY := __tools_build
 __tools_build:
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734817;
	b=aF8/BWhh1J3vKFvuGCYnyHEspzZ1ADiIpBn0ZSdlwwdZxP/abpaa9D5reEw8BrS5D5EN
	 QX2HIgyI2ZD/LlRsjtDJZ1TAjMgMplEKXsJu3whG4PSP+Uwj29CIsrcGgkEqTKWutLSn5
	 +HM2V5BBmxdCC/pbHIFbjsTpudPKkwEBEinJ/FZrtLX0VWHJHmVBFWDk8en2nU1sUQb/A
	 ZBpZ9mfWra/Fkp05xWd9aZlZAOYHcw6hFZyzfsYBpUWuNWQEpEWlwhtP00w6jbZpdNvSs
	 BSP9LwsL6rbtKP+iKeq3wQCpfke8qovp2BGKpEZ87LXGpD3bT5RYVfrz9T3gZZiXEWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+tLR+K/5MjGhaKlAca8NdzS1hPAka0tijXrMYuc3u+k=;
	b=F2FEvZ9ZcAoL6Mhkej0mLhwYSIsA0iYEgm0eSrWC1grXQJJInKGPNLxX518ICWDwLIrX
	 h0FtE+MFwL4wxIp3Dkdb5KODbBbEJ72viGQF/q7KP2xGlTD0rBKF8QLBa8v8k0Pfo/kWE
	 ySYky77jI7wdGDWt1xa9rPZFxgA1xgjoB2Dc8UZKEvayTvxgaJWRM2S3s4irf1IajkW+y
	 3oKfgtI6kIoZut3oRMSkic84OPU9TtMd+bHipNQukytjsyypIMsSroyW0Hr4HxmtBL6aF
	 qjkVZREKPSEv26pUCGIiiccGXqpJB+LAIAFRwmfn0ys6B/4BC/MA+2Tyam5cG8uoL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oj3JDBfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B49606A33A;
	Sun, 20 Dec 2026 02:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oj3JDBfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C66F1F000D9;
	Sun, 20 Dec 2026 02:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734817;
	bh=+tLR+K/5MjGhaKlAca8NdzS1hPAka0tijXrMYuc3u+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oj3JDBfFMQZ+XLSyeZjRzVsRkS8e6PJRce850Bhtp1xDRVtEPrBVTiUWVC660mnoO
	 e1xloj4TdmNhzBEHfYT8V0LAKkUYUnxERrT+0pGlVFvzOd2L5DJRYKgkYh47a0qe32
	 1qy3KHbDEWUyPYqopLytuS+3rEvdOoZVNc2A38InCLVTzz4yxQr/e8YAewijZfVB+q
	 YGGJpwm8sYmta40fPwYamMwYIITZo0duvLxnicUJ9oD8qHQbRcdwT5GVtG5Cw3fGVo
	 YOfJBq3aClOKmTOra4ZENpf+dKAUpKuc8q693TbuXuE7WT01ccUhWM8kMWUrHng1Ht
	 LCkkZ5cQ/h5iA==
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
Subject: [PATCH v5 6/9] tools: build perf in tools_build
Date: Sat, 19 Dec 2026 21:46:37 -0500
Message-ID: <20261220024640.1480089-7-sashal@kernel.org>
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

Add CONFIG_TOOLS_BUILD_PERF. perf is built as it is built standalone,
with optional features enabled when their libraries are installed, and
with perf's WERROR setting following CONFIG_WERROR. The feature table is
left out of the kernel build log.

CONFIG_TOOLS_BUILD_PERF_MINIMAL builds it with MINIMAL=1 instead, which
turns every optional feature off, so the result does not depend on the
build machine. Without MINIMAL=1 perf does not build when pkg-config,
libelf or libtraceevent is missing for the target, or when the build
machine has no python-config whose Python is 3.9 or later, which jevents
needs. The option can therefore only be turned off when Kconfig finds
all of them, and never with CONFIG_COMPILE_TEST. A build test,
randconfig included, then does not fail over something the machine does
not have.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Acked-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/Kconfig         | 26 ++++++++++++++++++++++++++
 tools/Makefile.kbuild | 10 ++++++++++
 2 files changed, 36 insertions(+)

diff --git a/tools/Kconfig b/tools/Kconfig
index 99de0437c14af..73832c137089c 100644
--- a/tools/Kconfig
+++ b/tools/Kconfig
@@ -57,6 +57,32 @@ config TOOLS_BUILD_IIO
 	help
 	  Build tools/iio (lsiio, iio_event_monitor, iio_generic_buffer).
 
+config TOOLS_BUILD_PERF
+	bool "perf"
+	help
+	  Build tools/perf. As in a standalone perf build, optional
+	  features are enabled when the libraries they need are installed.
+
+# What perf does not build without, unless it is built with MINIMAL=1
+config TOOLS_BUILD_PERF_LIBS
+	def_bool $(success,command -v $(CROSS_COMPILE)pkg-config || command -v pkg-config) && \
+		 $(success,echo 'int main(void) { return 0; }' | $(CC) $(CLANG_FLAGS) $(USERCFLAGS) $(USERLDFLAGS) $(m64-flag) `$(CROSS_COMPILE)pkg-config --cflags --libs libtraceevent 2>/dev/null || pkg-config --cflags --libs libtraceevent` -include libelf.h -include trace-seq.h -x c - -o /dev/null -lelf) && \
+		 $(success,p=`command -v python3-config || command -v python-config || command -v python2-config` && ${p%-config} -c 'import sys; sys.exit(sys.hexversion < 0x03090000)')
+
+config TOOLS_BUILD_PERF_MINIMAL
+	bool "Build perf with all optional features disabled" if TOOLS_BUILD_PERF_LIBS && !COMPILE_TEST
+	depends on TOOLS_BUILD_PERF
+	default !TOOLS_BUILD_PERF_LIBS || COMPILE_TEST
+	help
+	  Build perf with MINIMAL=1, which turns off every optional
+	  feature, so that the result does not depend on which libraries
+	  the build machine has installed. This is always on when
+	  pkg-config, libelf or libtraceevent is missing for the target,
+	  or python-config and Python 3.9 on the build machine, as perf
+	  does not build without them otherwise, and with COMPILE_TEST,
+	  which keeps build tests such as allmodconfig the same on every
+	  machine.
+
 config TOOLS_BUILD_SPI
 	bool "SPI tools"
 	help
diff --git a/tools/Makefile.kbuild b/tools/Makefile.kbuild
index ff9fa17274bba..e599432a6de5a 100644
--- a/tools/Makefile.kbuild
+++ b/tools/Makefile.kbuild
@@ -104,6 +104,16 @@ PHONY += $(tool-targets)
 $(tool-targets): tool-%: FORCE
 	$(call build,$*,$(outdir)/$*,O=$(outdir)/$* CC='$(call escsq,$(tools-cc))',,TOOLS_BUILD_$(shell echo $* | tr a-z A-Z))
 
+# perf, without the feature table in the kernel build log
+perf-flags := CC='$(call escsq,$(tools-cc))' FEATURE_DISPLAY= WERROR=$(if $(CONFIG_WERROR),1,0)
+perf-flags-$(CONFIG_TOOLS_BUILD_PERF_MINIMAL) += MINIMAL=1
+
+__tools_build: $(if $(CONFIG_TOOLS_BUILD_PERF),perf)
+
+PHONY += perf
+perf: FORCE
+	$(call build,perf,$(outdir)/perf,-f Makefile.perf O=$(outdir)/perf $(perf-flags) $(perf-flags-y),,TOOLS_BUILD_PERF)
+
 PHONY += FORCE
 FORCE:
 
-- 
2.53.0


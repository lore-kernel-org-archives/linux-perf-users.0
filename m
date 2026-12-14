Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272998;
	b=J7RqB2o+RunV7lC4Qwdumq99k6bE1L6rkfIlQ6JOcTzBqqbRb4xRCzlFEjwva8TOiz47
	 BFyh7R/QcjoR8QVfP6eS92o+fJYPYTyvLaZoVkNZYsxKLpUzxWi4ncLLOMpwGuZR/dPFm
	 HC/CPDysaij+JJ2pA22AjMPepME22VDn4pHZtPLcTJ2vPVol760nRKahtU0+VPR0s9NG4
	 u0uCceITC5hTDtYdBW/NngAPw0u+qPoiAHTVxkNlpl0JQLZz5toSZXhUHTKrjKvuHWU1w
	 c6GAkWp5LsKGB/FwU81K9UhskljuPYqLlkW7jyZFbHE5UnVnjxIqH+SEebjAJk6dWkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=HjdZo7ftNMxR/ONTzYcFhnMHPIoYueCQ0qI9nDJQ0C4=;
	b=waV33lbuwbK7Bs8/7AGRsdRBlXignedysQipPuCHpa696pNE6b0Gh55MP+nLciTJeldB
	 ZyASPVPE6PYcCUmN+VtAiXsdl/vNNtP/Is2EU8i2wRMnxSvMqUTKQthferrZBh2fCEejL
	 q6w1mtpr2gkbl3zSD0z+I4Wax997/WzJLzEo/RmQSVymUtVqRh9EhwEM0sIAmgp9dB8it
	 zpPqnBHX6fXkhr4VyOkARnW44dNfTTcGK8PIeuqCl1mYEg9OXfxvd6XWn5vf5u4DrDRT8
	 WYwVVvEC7F9sz4Q/bcSNW9U/K7GmvNm1s4P0vVYBf4InhAqSL4rIQbgUvAUiDv83ILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VDyR5H8K;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCA660A3804
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCA660A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VDyR5H8K
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso1788299c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272997; x=1797877797; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjdZo7ftNMxR/ONTzYcFhnMHPIoYueCQ0qI9nDJQ0C4=;
        b=VDyR5H8K5+PawVlOLH9zXyKbkZid7fsM3F/yDHfE9RpbhVIg/p+axhjjt8ZOLZ5JVk
         snskrmjmKa99/4E0Wm4hjAwEX4sq3FhmuiouBu3LHEe+pIbJYxsEMia1dGSYewGbI3xu
         DL92ddPukCst8Nqf69vs/lKT6excfPpbBYIMuVsHwxmOwf84qThscuxlOCQ+7px2b3hZ
         NdzVGPz7hMqrl43r+Hx2k2xue5MfUhY9D+PUlofd4yqDcLvyx+eEC/+5REwq0uofgtIJ
         r6Wf4DaxqEHvoHM0lLELFd/F3YvYKKohhl0fwYNGNyQd2kgR0YfQeOR6IlvyJpQrckRB
         A6YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272997; x=1797877797;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjdZo7ftNMxR/ONTzYcFhnMHPIoYueCQ0qI9nDJQ0C4=;
        b=xbzWb5DnmP6uLS+AznmnVE2UjwxZSteZ5iyfxGfuMyikVLqdQNCM1ON9mgMiel81dx
         UspGEVVAenS8i+zashIG3J83Tks5cB6nHKLiDsiYWD5m2UjU9c/9gmAJgT5SYC6xmT0v
         4rSYrggNzTiEeu6DzkWzW5Igae5oArbfztkB3WI4iIERha16bLAqYq1ohRiiOsgFy6eU
         WI8SK+lqS8sokh1pmzvSMdvMIXUoJxnsZM5PFzScZ3p3czONB4akDs1yGMMg1Q8WiFfc
         Hd7oaMhiuQPhLqmaGuOo3ziwpsPYBHCw9VzRdzDkUVcqnYckLtAtXym1NH0hk7vQ/LWo
         cX5Q==
X-Gm-Message-State: APuU4Z8+yc3AX65sLnO/xpFwYkORDrc1chb3EjAe8wz+w5qEDTVrPr6j
	zaJh6utK6nOgL806C779BvwN/Z21smWbKv+Sc83sVLoqfhO0hQZdso3Muad7NQZBWsKcNE19768
	y7FI+FNT2ow==
X-Received: from dlgu12-n1.prod.google.com ([2002:a05:701a:cc0c:10b0:1b5:fdd0:604d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:458e:10b0:1b2:6eef:3f32
 with SMTP id a92af1059eb24-1b6252ecdecmr4966404c88.37.1797272996431; Mon, 14
 Dec 2026 10:29:56 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:19 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-16-irogers@google.com>
Subject: [PATCH v13 15/15] perf config: Add core.lazy-load-symbols config and
 CLI options
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously only perf report, perf script, and perf top exposed
--lazy-load-symbols, and perfconfig had no knob to toggle
symbol_conf.lazy_load_symbols for other subcommands.

Add:
- core.lazy-load-symbols in tools/perf/util/config.c (documented in
  perf-config.txt) so any perf subcommand can enable or disable lazy
  symbol loading via perfconfig or PERF_CONFIG.
- --[no-]lazy-load-symbols to perf annotate, perf c2c report, perf
  diff, perf probe, perf trace, and perf bench internals symbols (along
  with their documentation).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-annotate.txt | 5 +++++
 tools/perf/Documentation/perf-c2c.txt      | 5 +++++
 tools/perf/Documentation/perf-config.txt   | 6 ++++++
 tools/perf/Documentation/perf-diff.txt     | 5 +++++
 tools/perf/Documentation/perf-probe.txt    | 5 +++++
 tools/perf/Documentation/perf-trace.txt    | 5 +++++
 tools/perf/bench/symbols.c                 | 9 ++++++++-
 tools/perf/builtin-annotate.c              | 2 ++
 tools/perf/builtin-c2c.c                   | 2 ++
 tools/perf/builtin-diff.c                  | 2 ++
 tools/perf/builtin-probe.c                 | 2 ++
 tools/perf/builtin-trace.c                 | 2 ++
 tools/perf/tests/builtin-test.c            | 7 ++++---
 tools/perf/util/config.c                   | 3 +++
 14 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/tools/perf/Documentation/perf-annotate.txt b/tools/perf/Documentation/perf-annotate.txt
index d27eff28ba4f..48251acf66d3 100644
--- a/tools/perf/Documentation/perf-annotate.txt
+++ b/tools/perf/Documentation/perf-annotate.txt
@@ -147,6 +147,11 @@ include::itrace.txt[]
 --demangle-kernel::
 	Demangle kernel symbol names to human readable form (for C++ kernels).
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 --percent-type::
 	Set annotation percent type from following choices:
 	  global-period, local-period, global-hits, local-hits
diff --git a/tools/perf/Documentation/perf-c2c.txt b/tools/perf/Documentation/perf-c2c.txt
index 7a0cf31be7ed..c6ac619618c2 100644
--- a/tools/perf/Documentation/perf-c2c.txt
+++ b/tools/perf/Documentation/perf-c2c.txt
@@ -154,6 +154,11 @@ REPORT OPTIONS
 --objdump=<path>::
         Path to objdump binary.
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 C2C RECORD
 ----------
 The perf c2c record command setup options related to HITM cacheline analysis
diff --git a/tools/perf/Documentation/perf-config.txt b/tools/perf/Documentation/perf-config.txt
index e68d6bfa32c3..9d1e0a8a85f8 100644
--- a/tools/perf/Documentation/perf-config.txt
+++ b/tools/perf/Documentation/perf-config.txt
@@ -222,6 +222,12 @@ core.*::
 	addr2line-timeout::
 		Sets a timeout (in milliseconds) for parsing 'addr2line'
 		output.  The default timeout is 5s.
+	lazy-load-symbols::
+		Read and demangle userspace ELF symbol names only when perf
+		needs them, reducing memory use when samples reference only a
+		small fraction of a binary's symbols. Defaults to 'false'. Can
+		be overridden by --[no-]lazy-load-symbols on supported
+		subcommands.
 
 	hybrid-merge::
 		Merge matching events from all hybrid core PMUs into one display
diff --git a/tools/perf/Documentation/perf-diff.txt b/tools/perf/Documentation/perf-diff.txt
index 8e4a3f093135..688da8a3ea82 100644
--- a/tools/perf/Documentation/perf-diff.txt
+++ b/tools/perf/Documentation/perf-diff.txt
@@ -189,6 +189,11 @@ OPTIONS
 	Enable hot streams comparison. Stream can be a callchain which is
 	aggregated by the branch records from samples.
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 COMPARISON
 ----------
 The comparison is governed by the baseline file. The baseline perf.data
diff --git a/tools/perf/Documentation/perf-probe.txt b/tools/perf/Documentation/perf-probe.txt
index 2e5790325430..aa47b487f21b 100644
--- a/tools/perf/Documentation/perf-probe.txt
+++ b/tools/perf/Documentation/perf-probe.txt
@@ -154,6 +154,11 @@ OPTIONS
 	Demangle kernel symbols. --no-demangle-kernel is also available
 	for disabling kernel demangling.
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 In absence of -m/-x options, perf probe checks if the first argument after
 the options is an absolute path name. If its an absolute path, perf probe
 uses it as a target module/target user space binary to probe.
diff --git a/tools/perf/Documentation/perf-trace.txt b/tools/perf/Documentation/perf-trace.txt
index fabb37258751..92a5b584a626 100644
--- a/tools/perf/Documentation/perf-trace.txt
+++ b/tools/perf/Documentation/perf-trace.txt
@@ -237,6 +237,11 @@ the thread executes on the designated CPUs. Default is to monitor all CPUs.
 	because the file may be huge. A time out is needed in such cases.
 	This option sets the time out limit. The default value is 500 ms.
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 --sort-events::
 	Do sorting on batches of events, use when noticing out of order events that
 	may happen, for instance, when a thread gets migrated to a different CPU
diff --git a/tools/perf/bench/symbols.c b/tools/perf/bench/symbols.c
index c5043fc08198..0dcdd0976211 100644
--- a/tools/perf/bench/symbols.c
+++ b/tools/perf/bench/symbols.c
@@ -41,6 +41,8 @@ static const struct option options[] = {
 		     "Number of incremental symbol appends per iteration (default: 200)"),
 	OPT_BOOLEAN(0, "no-demangle", &no_demangle,
 		    "Disable symbol demangling during ELF load"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_END()
 };
 
@@ -238,17 +240,21 @@ int bench_symbols(int argc, const char **argv)
 	char exe_buf[PATH_MAX];
 	const char *path;
 	bool orig_demangle;
+	bool orig_lazy = symbol_conf.lazy_load_symbols;
 	bool skipped = false;
 	int err;
 
 	argc = parse_options(argc, argv, options, bench_usage, 0);
 	if (argc) {
 		usage_with_options(bench_usage, options);
+		symbol_conf.lazy_load_symbols = orig_lazy;
 		exit(EXIT_FAILURE);
 	}
 
-	if (symbol__init(NULL) < 0)
+	if (symbol__init(NULL) < 0) {
+		symbol_conf.lazy_load_symbols = orig_lazy;
 		return -1;
+	}
 
 	orig_demangle = symbol_conf.demangle;
 	if (no_demangle)
@@ -268,6 +274,7 @@ int bench_symbols(int argc, const char **argv)
 		err = do_synthetic_symbols_bench();
 
 	symbol_conf.demangle = orig_demangle;
+	symbol_conf.lazy_load_symbols = orig_lazy;
 	symbol__exit();
 	return err;
 }
diff --git a/tools/perf/builtin-annotate.c b/tools/perf/builtin-annotate.c
index bbac3d391082..068fac3c6cd6 100644
--- a/tools/perf/builtin-annotate.c
+++ b/tools/perf/builtin-annotate.c
@@ -799,6 +799,8 @@ int cmd_annotate(int argc, const char **argv)
 		    "Enable symbol demangling"),
 	OPT_BOOLEAN(0, "demangle-kernel", &symbol_conf.demangle_kernel,
 		    "Enable kernel symbol demangling"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_BOOLEAN(0, "show-total-period", &symbol_conf.show_total_period,
 		    "Show a column with the sum of periods"),
 	OPT_BOOLEAN('n', "show-nr-samples", &symbol_conf.show_nr_samples,
diff --git a/tools/perf/builtin-c2c.c b/tools/perf/builtin-c2c.c
index 403cdf06db49..9b57178513aa 100644
--- a/tools/perf/builtin-c2c.c
+++ b/tools/perf/builtin-c2c.c
@@ -3324,6 +3324,8 @@ static int perf_c2c__report(int argc, const char **argv)
 		   "Specify disassembler style (e.g. -M intel for intel syntax)"),
 	OPT_STRING(0, "objdump", &objdump_path, "path",
 		   "objdump binary to use for disassembly and annotations"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_PARENT(c2c_options),
 	OPT_END()
 	};
diff --git a/tools/perf/builtin-diff.c b/tools/perf/builtin-diff.c
index 9fa8e900637b..3a75b30e5221 100644
--- a/tools/perf/builtin-diff.c
+++ b/tools/perf/builtin-diff.c
@@ -1296,6 +1296,8 @@ static const struct option options[] = {
 		   "only consider symbols in these tids"),
 	OPT_BOOLEAN(0, "stream", &pdiff.stream,
 		    "Enable hot streams comparison."),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_END()
 };
 
diff --git a/tools/perf/builtin-probe.c b/tools/perf/builtin-probe.c
index a67b565278ae..66b70392bc33 100644
--- a/tools/perf/builtin-probe.c
+++ b/tools/perf/builtin-probe.c
@@ -596,6 +596,8 @@ __cmd_probe(int argc, const char **argv)
 		    "Enable symbol demangling"),
 	OPT_BOOLEAN(0, "demangle-kernel", &symbol_conf.demangle_kernel,
 		    "Enable kernel symbol demangling"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_BOOLEAN(0, "cache", &probe_conf.cache, "Manipulate probe cache"),
 	OPT_CALLBACK(0, "symfs", NULL, "directory[,layout]", SYMFS_HELP,
 		     symbol__config_symfs),
diff --git a/tools/perf/builtin-trace.c b/tools/perf/builtin-trace.c
index 101511c79c63..56f231afc59a 100644
--- a/tools/perf/builtin-trace.c
+++ b/tools/perf/builtin-trace.c
@@ -5883,6 +5883,8 @@ int cmd_trace(int argc, const char **argv)
 			"print the PERF_RECORD_SAMPLE PERF_SAMPLE_ info, for debugging"),
 	OPT_UINTEGER(0, "proc-map-timeout", &proc_map_timeout,
 			"per thread proc mmap processing timeout in ms"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_CALLBACK('G', "cgroup", &trace, "name", "monitor event in cgroup name only",
 		     trace__parse_cgroups),
 	OPT_INTEGER('D', "delay", &trace.opts.target.initial_delay,
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 26e608167d9f..c88e96988a99 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -2468,17 +2468,18 @@ int cmd_test(int argc, const char **argv)
 
 	/*
 	 * Isolate the test suite from the user's ~/.perfconfig to ensure
-	 * behavior isn't impacted by custom variables (e.g. core.hybrid-merge).
+	 * behavior isn't impacted by custom variables (e.g. core.hybrid-merge
+	 * or core.lazy-load-symbols).
 	 * Setting PERF_CONFIG isolates the perf commands run by the shell
 	 * tests, config_exclusive_filename does the same for this process.
-	 * Config values already read by main's perf_config are reset here, so
-	 * far only the hybrid-merge value is known to alter test output.
+	 * Config values already read by main's perf_config are reset here.
 	 */
 	if (setenv("PERF_CONFIG", "/dev/null", 1) < 0)
 		return -1;
 	config_exclusive_filename = "/dev/null";
 	perf_config__exit();
 	symbol_conf.hybrid_merge = false;
+	symbol_conf.lazy_load_symbols = false;
 
 	/* Unbuffered output */
 	setvbuf(stdout, NULL, _IONBF, 0);
diff --git a/tools/perf/util/config.c b/tools/perf/util/config.c
index 83963e607506..214f3a331b55 100644
--- a/tools/perf/util/config.c
+++ b/tools/perf/util/config.c
@@ -493,6 +493,9 @@ static int perf_default_core_config(const char *var, const char *value)
 	if (!strcmp(var, "core.addr2line-disable-warn"))
 		symbol_conf.addr2line_disable_warn = perf_config_bool(var, value);
 
+	if (!strcmp(var, "core.lazy-load-symbols"))
+		symbol_conf.lazy_load_symbols = perf_config_bool(var, value);
+
 	if (!strcmp(var, "core.hybrid-merge")) {
 		/*
 		 * Note, this is for sampling tools like perf report and top.
-- 
2.56.1.987.g2ec0ab4260-goog


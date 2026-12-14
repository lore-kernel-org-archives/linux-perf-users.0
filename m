Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268742;
	b=pVjO2+Vna3p637MEEtf+Kj1AdoeCTQ/XsNIkNb06H5up0g4f8/Rl92eka+P5AOFIZnxM
	 Mc4on0m5venrLYrcXUMRBBLF0rC/lSM9F5a/wJ58H+SahGOd1hqmQOBG7JR6PN46Oo1F7
	 c4nNi/yXOIpLNC8FKdfhcCGm2qvC7pzv4XQoWK3P1ZA3dCs6HFjYQO8XWGw61WwK53W7U
	 vFdfvI3XH+GmSY3ZtyQQls/+Sq3bolzB0XhGfTuXzpkcf1brE/+gjmnpO39ACt9LJzH+J
	 mtyqH8913ZTO9VW1B8AGXuH5RGBzRNJFBqaBNONTufMOrnrAcfGclG7VVcmX5LAROZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WMWQFnpYFYFuweXi8AQ8aFRrxMzDo+T2t+ZZ1FVoWXQ=;
	b=MwqnbD8PPCBxFZBoujgDzylUaQkgzIuk2NBWgBtrqW6hr1sH+ngbsR105jWU2Vki16n2
	 hgaWdge5I8qX2gaczqaYePgw/ruF0LlPJ+gmeJl7DIgG6tgAuMvBIt7p8R7Stms3OEwe7
	 iTAF7Lx06o74bf5GGq7uHGER3BAMHVPFK+cuMLnjnqUnsMRqUw84j7iQGvpMNSyEZHSIy
	 wT42F11ivIrjhdv0N74RGl7ZbV3iAkbswiWsUcwddL2j6CVSka78mnHqsPp2HHIfKzf15
	 qPlLf2ZSY5/YvhUP2jctfc3Lf88QSf1OZ4NEIjNMQimTi8VIKcfIKntsOp9Wtxfs8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LP7zWRJ8;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B47606A6A3
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B47606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LP7zWRJ8
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-49dd26d6f07so2896814fac.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 09:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797268741; x=1797873541; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMWQFnpYFYFuweXi8AQ8aFRrxMzDo+T2t+ZZ1FVoWXQ=;
        b=LP7zWRJ8xA44BFIpmXGVcyIHbb72RxsCC2iy6/1Mv+ZeSigPqcom5rUyxN+yk8kvv/
         E8KYPM/b+pFRAHBONouzrnK/dO4cybVIwd11b+t77JA82Fsrwj30gH8gHXBQRe1Ipy2q
         SM7Cp7bHcCfFAfqm5eD0p8NVTuonT2FSz+y7si8IJwF35bemxQaSSJOZx0bM93fmvh8L
         EtVvhVxclCoil44oqRth2bZdSPmABpxqaebl5vTeuXEQaFhL2XPQjo3Zi8YyfzZj8Dep
         DDBZczhv4YUj14+8CbCSeaCvWJu0cetkPdzSACJ+mii1tJXfFsWJWxy7xUXzGuyDDAza
         8n+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268741; x=1797873541;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMWQFnpYFYFuweXi8AQ8aFRrxMzDo+T2t+ZZ1FVoWXQ=;
        b=0fQZfcSZfA7dzS5+k4TiB61SbChsCjbQIvw4fxW3sCqfO8M7L4ReGys874uCZDo+oJ
         pF4sfbtM69pTDn9XF8rcQ2uEhOH/AgSyS5fakzdb2l7w3O6W+bItow0PH3L9Cs7N6oBe
         273QF/Tha66d2Wk00ZBptwM50WC26JU/HpTtVZUwmLiZ3evcc9fuxApJa2js+GRViXtG
         h9/FbWax0N0aNyJp1VTwFcUEFmb+blxcU6pc9tRmSsitiPOhDemrSRwvEwnvjYiGqQgX
         cGOEvRgp+QoBtiL/j8V+NNjJL/qzMaa4Eu2Dxpyy/VkXRHmeRuby7mrbLcAnrMaXQ/Tz
         PUMQ==
X-Forwarded-Encrypted: i=1; AL+hErE96qYDU4eoCQEK/AB6DRPDJb6iadj11zcWvtV55D8ws0CYKuVFbG/t2j0njaMFSdXrHTs+Mh5wFNtAKmVdwK0D@vger.kernel.org
X-Gm-Message-State: AB4q+uH0PV2XKTxzDxr4aQ0/przG9uNOpLigdAVY25in8MF18lsL2TYR
	BWc+IW+5MYm3m7pwZEWqom+QU7lAUjkpXT95V0+8Kqbn6NUj6wVN5txR9N8imVxVf+3FTTmCWzt
	woawh8XW25g==
X-Received: from oaaw21.prod.google.com ([2002:a05:6870:e135:b0:49e:165f:f6bf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:6b86:b0:48f:e137:dc7f
 with SMTP id 586e51a60fabf-4fef5c42fa9mr6626311fac.57.1797268740279; Mon, 14
 Dec 2026 09:19:00 -0800 (PST)
Date: Mon, 14 Dec 2026 09:18:32 -0800
In-Reply-To: <20261214171845.152676-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214171845.152676-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214171845.152676-4-irogers@google.com>
Subject: [PATCH v3 03/16] perf env: Add host_env() singleton
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add host_env() to provide a statically initialized singleton
struct perf_env representing the live host environment, replacing
ad-hoc stack and static host_env instances across subcommands,
utilities, benchmarks, and tests.

Populate and clean up host_env()'s command line in run_builtin() (and
route the direct 'trace' alias in main() through
handle_internal_command() so it uses run_builtin() too), and always
write HEADER_CMDLINE from host_env() so commands such as 'perf inject'
record their own invocation rather than duplicating perf_exe() onto an
input file's command line.

Drop the redundant struct perf_env * parameter from
machine__new_host(), machine__new_kallsyms(), machine__new_live(),
and __perf_session__new().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/bench/maps.c               |  11 +--
 tools/perf/bench/synthesize.c         |  29 +++----
 tools/perf/builtin-buildid-list.c     |   5 +-
 tools/perf/builtin-inject.c           |   3 +-
 tools/perf/builtin-kallsyms.c         |  12 +--
 tools/perf/builtin-kvm.c              |   8 +-
 tools/perf/builtin-lock.c             |   6 +-
 tools/perf/builtin-top.c              |  17 +---
 tools/perf/builtin-trace.c            |  18 +----
 tools/perf/perf.c                     |   9 ++-
 tools/perf/tests/code-reading.c       |   5 +-
 tools/perf/tests/dlfilter-test.c      |   5 +-
 tools/perf/tests/dwarf-unwind.c       |   5 +-
 tools/perf/tests/maps.c               |  21 +----
 tools/perf/tests/mmap-thread-lookup.c |   5 +-
 tools/perf/tests/namespaces.c         |   6 +-
 tools/perf/tests/symbol-lazy.c        |   6 +-
 tools/perf/tests/symbols.c            |   7 +-
 tools/perf/util/debug.c               |   6 +-
 tools/perf/util/env.c                 | 110 ++++++++++++++++++--------
 tools/perf/util/env.h                 |  10 +++
 tools/perf/util/header.c              |   2 +-
 tools/perf/util/machine.c             |  16 ++--
 tools/perf/util/machine.h             |  28 ++++++-
 tools/perf/util/parse-events.c        |   9 +--
 tools/perf/util/probe-event.c         |   5 +-
 tools/perf/util/rwsem.h               |   6 ++
 tools/perf/util/session.c             |   6 +-
 tools/perf/util/session.h             |  22 +++++-
 29 files changed, 199 insertions(+), 199 deletions(-)

diff --git a/tools/perf/bench/maps.c b/tools/perf/bench/maps.c
index da05d39c5e0b..9eff91ff1ed8 100644
--- a/tools/perf/bench/maps.c
+++ b/tools/perf/bench/maps.c
@@ -16,7 +16,6 @@
 #include "bench.h"
 #include "../util/debug.h"
 #include "../util/dso.h"
-#include "../util/env.h"
 #include "../util/machine.h"
 #include "../util/map.h"
 #include "../util/maps.h"
@@ -45,7 +44,6 @@ static int do_maps_bench(void)
 {
 	struct stats asc_stats, append_stats;
 	unsigned int total_dsos = nr_maps + nr_appends;
-	struct perf_env host_env;
 	struct machine *machine;
 	struct dso **dsos;
 	struct map **all_maps;
@@ -55,12 +53,9 @@ static int do_maps_bench(void)
 	if (total_dsos == 0)
 		return 0;
 
-	perf_env__init(&host_env);
-	machine = machine__new_live(&host_env, /*kernel_maps=*/false, getpid());
-	if (!machine) {
-		perf_env__exit(&host_env);
+	machine = machine__new_live(/*kernel_maps=*/false, getpid());
+	if (!machine)
 		return -ENOMEM;
-	}
 
 	dsos = calloc(total_dsos, sizeof(*dsos));
 	all_maps = calloc(total_dsos, sizeof(*all_maps));
@@ -68,7 +63,6 @@ static int do_maps_bench(void)
 		free(dsos);
 		free(all_maps);
 		machine__delete(machine);
-		perf_env__exit(&host_env);
 		return -ENOMEM;
 	}
 
@@ -186,7 +180,6 @@ static int do_maps_bench(void)
 	free(all_maps);
 	free(dsos);
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	return err;
 }
 
diff --git a/tools/perf/bench/synthesize.c b/tools/perf/bench/synthesize.c
index db2747fd4e09..7e6903fe8204 100644
--- a/tools/perf/bench/synthesize.c
+++ b/tools/perf/bench/synthesize.c
@@ -10,6 +10,7 @@
 #include <stdio.h>
 #include "bench.h"
 #include "../util/debug.h"
+#include "../util/env.h"
 #include "../util/session.h"
 #include "../util/stat.h"
 #include "../util/symbol.h"
@@ -111,7 +112,7 @@ static int do_run_single_threaded(struct perf_session *session,
 	return 0;
 }
 
-static int run_single_threaded(struct perf_env *host_env)
+static int run_single_threaded(void)
 {
 	struct perf_session *session;
 	struct target target = {
@@ -121,8 +122,7 @@ static int run_single_threaded(struct perf_env *host_env)
 	int err;
 
 	perf_set_singlethreaded();
-	session = __perf_session__new(/*data=*/NULL, /*tool=*/NULL,
-				      /*trace_event_repipe=*/false, host_env);
+	session = perf_session__new(/*data=*/NULL, /*tool=*/NULL);
 	if (IS_ERR(session)) {
 		pr_err("Session creation failed.\n");
 		return PTR_ERR(session);
@@ -152,8 +152,7 @@ static int run_single_threaded(struct perf_env *host_env)
 	return err;
 }
 
-static int do_run_multi_threaded(struct perf_env *host_env,
-				 struct target *target,
+static int do_run_multi_threaded(struct target *target,
 				 unsigned int nr_threads_synthesize)
 {
 	struct timeval start, end, diff;
@@ -167,8 +166,7 @@ static int do_run_multi_threaded(struct perf_env *host_env,
 	init_stats(&time_stats);
 	init_stats(&event_stats);
 	for (i = 0; i < multi_iterations; i++) {
-		session = __perf_session__new(/*data=*/NULL, /*tool=*/NULL,
-					      /*trace_event_repipe=*/false, host_env);
+		session = perf_session__new(/*data=*/NULL, /*tool=*/NULL);
 		if (IS_ERR(session))
 			return PTR_ERR(session);
 		atomic_set(&event_count, 0);
@@ -207,7 +205,7 @@ static int do_run_multi_threaded(struct perf_env *host_env,
 	return 0;
 }
 
-static int run_multi_threaded(struct perf_env *host_env)
+static int run_multi_threaded(void)
 {
 	struct target target = {
 		.cpu_list = "0"
@@ -233,7 +231,7 @@ static int run_multi_threaded(struct perf_env *host_env)
 		printf("  Number of synthesis threads: %u\n",
 			nr_threads_synthesize);
 
-		err = do_run_multi_threaded(host_env, &target, nr_threads_synthesize);
+		err = do_run_multi_threaded(&target, nr_threads_synthesize);
 		if (err)
 			return err;
 	}
@@ -243,7 +241,6 @@ static int run_multi_threaded(struct perf_env *host_env)
 
 int bench_synthesize(int argc, const char **argv)
 {
-	struct perf_env host_env;
 	int err = 0;
 
 	argc = parse_options(argc, argv, options, bench_usage, 0);
@@ -263,12 +260,9 @@ int bench_synthesize(int argc, const char **argv)
 	 * Initialize libelf, otherwise reading build IDs fails and the DSO
 	 * build ID cache is never populated.
 	 */
-	perf_env__init(&host_env);
-	err = symbol__init(&host_env);
-	if (err < 0) {
-		perf_env__exit(&host_env);
+	err = symbol__init(host_env());
+	if (err < 0)
 		return err;
-	}
 
 	printf("Reading mmaps using %s\n",
 	       synthesize_procmap_query && perf_event__procmap_query_supported()
@@ -276,12 +270,11 @@ int bench_synthesize(int argc, const char **argv)
 			: "/proc/pid/maps text");
 
 	if (run_st)
-		err = run_single_threaded(&host_env);
+		err = run_single_threaded();
 
 	if (!err && run_mt)
-		err = run_multi_threaded(&host_env);
+		err = run_multi_threaded();
 
 	symbol__exit();
-	perf_env__exit(&host_env);
 	return err;
 }
diff --git a/tools/perf/builtin-buildid-list.c b/tools/perf/builtin-buildid-list.c
index 5555f5dcefe4..f6159300ee63 100644
--- a/tools/perf/builtin-buildid-list.c
+++ b/tools/perf/builtin-buildid-list.c
@@ -45,14 +45,11 @@ static int buildid__map_cb(struct map *map, void *arg __maybe_unused)
 
 static void buildid__show_kernel_maps(void)
 {
-	struct perf_env host_env;
 	struct machine *machine;
 
-	perf_env__init(&host_env);
-	machine = machine__new_host(&host_env);
+	machine = machine__new_host();
 	machine__for_each_kernel_map(machine, buildid__map_cb, NULL);
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 }
 
 static int sysfs__fprintf_build_id(FILE *fp)
diff --git a/tools/perf/builtin-inject.c b/tools/perf/builtin-inject.c
index 9921a8b44a0a..13499b5035bb 100644
--- a/tools/perf/builtin-inject.c
+++ b/tools/perf/builtin-inject.c
@@ -2887,8 +2887,7 @@ int cmd_inject(int argc, const char **argv)
 		}
 	}
 	inject.session = __perf_session__new(&data, tool,
-					     /*trace_event_repipe=*/inject.output.is_pipe,
-					     /*host_env=*/NULL);
+					     /*trace_event_repipe=*/inject.output.is_pipe);
 
 	if (IS_ERR(inject.session)) {
 		ret = PTR_ERR(inject.session);
diff --git a/tools/perf/builtin-kallsyms.c b/tools/perf/builtin-kallsyms.c
index 3c4339982b16..e85beb380d9d 100644
--- a/tools/perf/builtin-kallsyms.c
+++ b/tools/perf/builtin-kallsyms.c
@@ -19,17 +19,10 @@
 
 static int __cmd_kallsyms(int argc, const char **argv)
 {
-	int i, err;
-	struct perf_env host_env;
+	int i, err = 0;
 	struct machine *machine = NULL;
 
-
-	perf_env__init(&host_env);
-	err = perf_env__set_cmdline(&host_env, argc, argv);
-	if (err)
-		goto out;
-
-	machine = machine__new_kallsyms(&host_env);
+	machine = machine__new_kallsyms();
 	if (machine == NULL) {
 		pr_err("Couldn't read /proc/kallsyms\n");
 		err = -1;
@@ -54,7 +47,6 @@ static int __cmd_kallsyms(int argc, const char **argv)
 	}
 out:
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	return err;
 }
 
diff --git a/tools/perf/builtin-kvm.c b/tools/perf/builtin-kvm.c
index c48d56b18487..1c1b979b3d73 100644
--- a/tools/perf/builtin-kvm.c
+++ b/tools/perf/builtin-kvm.c
@@ -1855,8 +1855,6 @@ static int kvm_events_live(struct perf_kvm_stat *kvm,
 		"perf kvm stat live [<options>]",
 		NULL
 	};
-	struct perf_env host_env;
-
 
 	/* event handling */
 	perf_tool__init(&kvm->tool, /*ordered_events=*/true);
@@ -1909,7 +1907,6 @@ static int kvm_events_live(struct perf_kvm_stat *kvm,
 		return err;
 	}
 
-	perf_env__init(&host_env);
 	kvm->evlist = kvm_live_event_list();
 	if (kvm->evlist == NULL) {
 		err = -1;
@@ -1922,9 +1919,7 @@ static int kvm_events_live(struct perf_kvm_stat *kvm,
 	/*
 	 * perf session
 	 */
-	kvm->session = __perf_session__new(/*data=*/NULL, &kvm->tool,
-					   /*trace_event_repipe=*/false,
-					   &host_env);
+	kvm->session = perf_session__new(/*data=*/NULL, &kvm->tool);
 	if (IS_ERR(kvm->session)) {
 		err = PTR_ERR(kvm->session);
 		kvm->session = NULL;
@@ -1945,7 +1940,6 @@ static int kvm_events_live(struct perf_kvm_stat *kvm,
 	perf_session__delete(kvm->session);
 	kvm->session = NULL;
 	evlist__put(kvm->evlist);
-	perf_env__exit(&host_env);
 
 	return err;
 }
diff --git a/tools/perf/builtin-lock.c b/tools/perf/builtin-lock.c
index 778923c92f42..6d557c552f36 100644
--- a/tools/perf/builtin-lock.c
+++ b/tools/perf/builtin-lock.c
@@ -2015,7 +2015,6 @@ static int __cmd_contention(int argc, const char **argv)
 		.owner = show_lock_owner,
 		.cgroups = RB_ROOT,
 	};
-	struct perf_env host_env;
 
 	lockhash_table = calloc(LOCKHASH_SIZE, sizeof(*lockhash_table));
 	if (!lockhash_table)
@@ -2032,9 +2031,7 @@ static int __cmd_contention(int argc, const char **argv)
 	eops.mmap2		 = perf_event__process_mmap2;
 	eops.tracing_data	 = perf_event__process_tracing_data;
 
-	perf_env__init(&host_env);
-	session = __perf_session__new(use_bpf ? NULL : &data, &eops,
-				/*trace_event_repipe=*/false, &host_env);
+	session = perf_session__new(use_bpf ? NULL : &data, &eops);
 
 	if (IS_ERR(session)) {
 		pr_err("Initializing perf session failed\n");
@@ -2157,7 +2154,6 @@ static int __cmd_contention(int argc, const char **argv)
 	evlist__put(con.evlist);
 	lock_contention_finish(&con);
 	perf_session__delete(session);
-	perf_env__exit(&host_env);
 	zfree(&lockhash_table);
 	return err;
 }
diff --git a/tools/perf/builtin-top.c b/tools/perf/builtin-top.c
index 02363e5c6460..058d70da3e14 100644
--- a/tools/perf/builtin-top.c
+++ b/tools/perf/builtin-top.c
@@ -1671,7 +1671,6 @@ int cmd_top(int argc, const char **argv)
 		NULL
 	};
 	int status = hists__init();
-	struct perf_env host_env;
 
 	if (status < 0)
 		return status;
@@ -1685,7 +1684,6 @@ int cmd_top(int argc, const char **argv)
 	if (top.evlist == NULL)
 		return -ENOMEM;
 
-	perf_env__init(&host_env);
 	status = perf_config(perf_top_config, &top);
 	if (status)
 		goto out_put_evlist;
@@ -1693,11 +1691,7 @@ int cmd_top(int argc, const char **argv)
 	 * Since the per arch annotation init routine may need the cpuid, read
 	 * it here, since we are not getting this from the perf.data header.
 	 */
-	status = perf_env__set_cmdline(&host_env, argc, argv);
-	if (status)
-		goto out_put_evlist;
-
-	status = perf_env__read_cpuid(&host_env);
+	status = perf_env__read_cpuid(host_env());
 	if (status) {
 		/*
 		 * Some arches do not provide a get_cpuid(), so just use pr_debug, otherwise
@@ -1816,7 +1810,7 @@ int cmd_top(int argc, const char **argv)
 		symbol_conf.show_branchflag_count = true;
 
 	if (opts->branch_stack) {
-		status = perf_env__read_core_pmu_caps(&host_env);
+		status = perf_env__read_core_pmu_caps(host_env());
 		if (status) {
 			pr_err("PMU capability data is not available\n");
 			goto out_put_evlist;
@@ -1836,9 +1830,7 @@ int cmd_top(int argc, const char **argv)
 
 	setup_browser(false);
 
-	top.session = __perf_session__new(/*data=*/NULL, /*tool=*/NULL,
-					  /*trace_event_repipe=*/false,
-					  &host_env);
+	top.session = perf_session__new(/*data=*/NULL, /*tool=*/NULL);
 	if (IS_ERR(top.session)) {
 		status = PTR_ERR(top.session);
 		top.session = NULL;
@@ -1925,7 +1917,7 @@ int cmd_top(int argc, const char **argv)
 			goto out_put_evlist;
 		}
 
-		if (evlist__add_bpf_sb_event(top.sb_evlist, &host_env)) {
+		if (evlist__add_bpf_sb_event(top.sb_evlist, host_env())) {
 			pr_err("Couldn't ask for PERF_RECORD_BPF_EVENT side band events.\n.");
 			status = -EINVAL;
 			evlist__put(top.sb_evlist);
@@ -1949,7 +1941,6 @@ int cmd_top(int argc, const char **argv)
 	evlist__put(top.evlist);
 	perf_session__delete(top.session);
 	annotation_options__exit();
-	perf_env__exit(&host_env);
 
 	return status;
 }
diff --git a/tools/perf/builtin-trace.c b/tools/perf/builtin-trace.c
index 101511c79c63..61a80d2d3685 100644
--- a/tools/perf/builtin-trace.c
+++ b/tools/perf/builtin-trace.c
@@ -142,7 +142,6 @@ struct syscall_fmt {
 };
 
 struct trace {
-	struct perf_env		host_env;
 	struct perf_tool	tool;
 	struct {
 		/** Sorted sycall numbers used by the trace. */
@@ -2121,20 +2120,14 @@ static char *trace__machine__resolve_kernel_addr(void *vmachine, unsigned long l
 	return machine__resolve_kernel_addr(vmachine, addrp, modp);
 }
 
-static int trace__symbols_init(struct trace *trace, int argc, const char **argv,
-			       struct evlist *evlist)
+static int trace__symbols_init(struct trace *trace, struct evlist *evlist)
 {
 	int err = symbol__init(NULL);
 
 	if (err)
 		return err;
 
-	perf_env__init(&trace->host_env);
-	err = perf_env__set_cmdline(&trace->host_env, argc, argv);
-	if (err)
-		goto out;
-
-	trace->host = machine__new_host(&trace->host_env);
+	trace->host = machine__new_host();
 	if (trace->host == NULL) {
 		err = -ENOMEM;
 		goto out;
@@ -2155,10 +2148,8 @@ static int trace__symbols_init(struct trace *trace, int argc, const char **argv,
 					    /*mmap_data=*/false,
 					    /*nr_threads_synthesize=*/1);
 out:
-	if (err) {
-		perf_env__exit(&trace->host_env);
+	if (err)
 		symbol__exit();
-	}
 	return err;
 }
 
@@ -2167,7 +2158,6 @@ static void trace__symbols__exit(struct trace *trace)
 	machine__delete(trace->host);
 	trace->host = NULL;
 
-	perf_env__exit(&trace->host_env);
 	symbol__exit();
 }
 
@@ -4838,7 +4828,7 @@ static int trace__run(struct trace *trace, int argc, const char **argv)
 		goto out_put_evlist;
 	}
 
-	err = trace__symbols_init(trace, argc, argv, evlist);
+	err = trace__symbols_init(trace, evlist);
 	if (err < 0) {
 		fprintf(trace->output, "Problems initializing symbol libraries!\n");
 		goto out_put_evlist;
diff --git a/tools/perf/perf.c b/tools/perf/perf.c
index d60bc929c257..1e464548cd2c 100644
--- a/tools/perf/perf.c
+++ b/tools/perf/perf.c
@@ -32,6 +32,7 @@
 #include "util/build-id.h"
 #include "util/config.h"
 #include "util/debug.h"
+#include "util/env.h"
 #ifdef HAVE_LIBTRACEEVENT
 #include "util/trace-event.h"
 #endif
@@ -380,12 +381,15 @@ static int run_builtin(const struct cmd_struct *p, int argc, const char **argv)
 		use_pager = 1;
 	commit_pager_choice();
 
-	status = p->fn(argc, argv);
+	status = perf_env__set_cmdline(host_env(), argc, argv);
+	if (!status)
+		status = p->fn(argc, argv);
 	perf_config__exit();
 #ifdef HAVE_LIBTRACEEVENT
 	trace_event__exit();
 #endif
 	exit_browser(status);
+	perf_env__exit(host_env());
 
 	if (status)
 		return status & 0xff;
@@ -543,7 +547,8 @@ int main(int argc, const char **argv)
 	if (strstarts(cmd, "trace")) {
 		setup_path();
 		argv[0] = "trace";
-		return cmd_trace(argc, argv);
+		handle_internal_command(argc, argv);
+		goto out;
 	}
 	/* Look for flags.. */
 	argv++;
diff --git a/tools/perf/tests/code-reading.c b/tools/perf/tests/code-reading.c
index 7b80c4ab6916..5eb30a791efa 100644
--- a/tools/perf/tests/code-reading.c
+++ b/tools/perf/tests/code-reading.c
@@ -715,12 +715,10 @@ static int do_test_code_reading(bool try_kcore)
 	struct dso *dso;
 	const char *events[] = { "cpu-cycles", "cpu-cycles:u", "cpu-clock", "cpu-clock:u", NULL };
 	int evidx = 0;
-	struct perf_env host_env;
 
 	pid = getpid();
 
-	perf_env__init(&host_env);
-	machine = machine__new_host(&host_env);
+	machine = machine__new_host();
 	if (!machine) {
 		pr_debug("machine__new_host failed\n");
 		goto out_err;
@@ -856,7 +854,6 @@ static int do_test_code_reading(bool try_kcore)
 	perf_cpu_map__put(cpus);
 	perf_thread_map__put(threads);
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	tested_sections__free(&tested_sections);
 
 	return err;
diff --git a/tools/perf/tests/dlfilter-test.c b/tools/perf/tests/dlfilter-test.c
index 204663571943..312fc7e8c49a 100644
--- a/tools/perf/tests/dlfilter-test.c
+++ b/tools/perf/tests/dlfilter-test.c
@@ -322,7 +322,6 @@ static int run_perf_script(struct test_data *td)
 
 static int test__dlfilter_test(struct test_data *td)
 {
-	struct perf_env host_env;
 	u64 sample_type = TEST_SAMPLE_TYPE;
 	pid_t pid = 12345;
 	pid_t tid = 12346;
@@ -356,8 +355,7 @@ static int test__dlfilter_test(struct test_data *td)
 		return test_result("Failed to find program symbols", TEST_FAIL);
 
 	pr_debug("Creating new host machine structure\n");
-	perf_env__init(&host_env);
-	td->machine = machine__new_host(&host_env);
+	td->machine = machine__new_host();
 
 	td->fd = creat(td->perf_data_file_name, 0644);
 	if (td->fd < 0)
@@ -390,7 +388,6 @@ static int test__dlfilter_test(struct test_data *td)
 
 	err = run_perf_script(td) ? TEST_FAIL : TEST_OK;
 out:
-	perf_env__exit(&host_env);
 	return err;
 }
 
diff --git a/tools/perf/tests/dwarf-unwind.c b/tools/perf/tests/dwarf-unwind.c
index 9ed78d00fb87..d324c9c09b0b 100644
--- a/tools/perf/tests/dwarf-unwind.c
+++ b/tools/perf/tests/dwarf-unwind.c
@@ -181,7 +181,6 @@ NO_TAIL_CALL_ATTRIBUTE noinline int test_dwarf_unwind__krava_1(struct thread *th
 noinline int test__dwarf_unwind(struct test_suite *test __maybe_unused,
 				int subtest __maybe_unused)
 {
-	struct perf_env host_env;
 	struct machine *machine;
 	struct thread *thread;
 	int err = -1;
@@ -190,8 +189,7 @@ noinline int test__dwarf_unwind(struct test_suite *test __maybe_unused,
 	callchain_param.record_mode = CALLCHAIN_DWARF;
 	dwarf_callchain_users = true;
 
-	perf_env__init(&host_env);
-	machine = machine__new_live(&host_env, /*kernel_maps=*/true, pid);
+	machine = machine__new_live(/*kernel_maps=*/true, pid);
 	if (!machine) {
 		pr_err("Could not get machine\n");
 		goto out;
@@ -216,7 +214,6 @@ noinline int test__dwarf_unwind(struct test_suite *test __maybe_unused,
 
  out:
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	return err;
 }
 
diff --git a/tools/perf/tests/maps.c b/tools/perf/tests/maps.c
index 7f48f944aa67..42d45910dc00 100644
--- a/tools/perf/tests/maps.c
+++ b/tools/perf/tests/maps.c
@@ -6,7 +6,6 @@
 #include <linux/kernel.h>
 #include "debug.h"
 #include "dso.h"
-#include "env.h"
 #include "map.h"
 #include "maps.h"
 #include "tests.h"
@@ -103,12 +102,10 @@ static int test__maps__merge_in(struct test_suite *t __maybe_unused, int subtest
 	};
 	struct map *map_kcore1, *map_kcore2, *map_kcore3;
 	int ret;
-	struct perf_env host_env;
 	struct machine *machine;
 	struct maps *maps;
 
-	perf_env__init(&host_env);
-	machine = machine__new_live(&host_env, /*kernel_maps=*/false, getpid());
+	machine = machine__new_live(/*kernel_maps=*/false, getpid());
 	maps = maps__new(machine);
 
 	TEST_ASSERT_VAL("failed to create machine", machine);
@@ -170,7 +167,6 @@ static int test__maps__merge_in(struct test_suite *t __maybe_unused, int subtest
 	map__zput(map_kcore2);
 	map__zput(map_kcore3);
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	return TEST_OK;
 }
 
@@ -201,12 +197,10 @@ static int test__maps__fixup_overlap_and_insert(struct test_suite *t __maybe_unu
 	struct map *map_split, *map_eclipse;
 	int ret;
 	unsigned int i;
-	struct perf_env host_env;
 	struct machine *machine;
 	struct maps *maps;
 
-	perf_env__init(&host_env);
-	machine = machine__new_live(&host_env, /*kernel_maps=*/false, getpid());
+	machine = machine__new_live(/*kernel_maps=*/false, getpid());
 	maps = maps__new(machine);
 
 	TEST_ASSERT_VAL("failed to create machine", machine);
@@ -250,7 +244,6 @@ static int test__maps__fixup_overlap_and_insert(struct test_suite *t __maybe_unu
 
 	maps__zput(maps);
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	return TEST_OK;
 }
 
@@ -264,7 +257,6 @@ static bool remove_not_keep_cb(struct map *map, void *data)
 static int check_remove_after_end_update(bool swap_order, bool use_by_name,
 					 bool use_fixup_end, bool use_remove_maps)
 {
-	struct perf_env host_env;
 	struct machine *machine;
 	struct maps *maps;
 	struct map *map_a = NULL, *map_b = NULL, *map_keep = NULL, *missing = NULL;
@@ -278,8 +270,7 @@ static int check_remove_after_end_update(bool swap_order, bool use_by_name,
 	};
 	int ret = TEST_FAIL;
 
-	perf_env__init(&host_env);
-	machine = machine__new_live(&host_env, /*kernel_maps=*/false, getpid());
+	machine = machine__new_live(/*kernel_maps=*/false, getpid());
 	maps = maps__new(machine);
 	if (!machine || !maps)
 		goto out_env;
@@ -369,7 +360,6 @@ static int check_remove_after_end_update(bool swap_order, bool use_by_name,
 out_env:
 	maps__zput(maps);
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	return ret;
 }
 
@@ -401,13 +391,11 @@ static int test__maps__tail_insert(struct test_suite *t __maybe_unused,
 		{ "map_d", 4000, 5000 },
 	};
 	struct map *map, *found;
-	struct perf_env host_env;
 	struct machine *machine;
 	struct maps *maps;
 	int ret;
 
-	perf_env__init(&host_env);
-	machine = machine__new_live(&host_env, /*kernel_maps=*/false, getpid());
+	machine = machine__new_live(/*kernel_maps=*/false, getpid());
 	maps = maps__new(machine);
 
 	TEST_ASSERT_VAL("failed to create machine", machine);
@@ -433,7 +421,6 @@ static int test__maps__tail_insert(struct test_suite *t __maybe_unused,
 
 	maps__zput(maps);
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	return TEST_OK;
 }
 
diff --git a/tools/perf/tests/mmap-thread-lookup.c b/tools/perf/tests/mmap-thread-lookup.c
index 0c5619c6e6e9..7559123983c5 100644
--- a/tools/perf/tests/mmap-thread-lookup.c
+++ b/tools/perf/tests/mmap-thread-lookup.c
@@ -156,7 +156,6 @@ static int synth_process(struct machine *machine)
 
 static int mmap_events(synth_cb synth)
 {
-	struct perf_env host_env;
 	struct machine *machine;
 	int err, i;
 
@@ -169,8 +168,7 @@ static int mmap_events(synth_cb synth)
 	 */
 	TEST_ASSERT_VAL("failed to create threads", !threads_create());
 
-	perf_env__init(&host_env);
-	machine = machine__new_host(&host_env);
+	machine = machine__new_host();
 
 	dump_trace = verbose > 1 ? 1 : 0;
 
@@ -212,7 +210,6 @@ static int mmap_events(synth_cb synth)
 	}
 
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 	return err;
 }
 
diff --git a/tools/perf/tests/namespaces.c b/tools/perf/tests/namespaces.c
index 48ad2f836b36..ecd5ef3daa4b 100644
--- a/tools/perf/tests/namespaces.c
+++ b/tools/perf/tests/namespaces.c
@@ -73,14 +73,14 @@ static int process_boot_id_feature(const struct perf_tool *tool,
 	return perf_event__process_feature(tool, ftool->session, event);
 }
 
-static int test_boot_id_feature_event(struct perf_env *host_env)
+static int test_boot_id_feature_event(void)
 {
 	struct boot_id_feature_tool ftool = {};
 	struct perf_session *session;
 	int ret = -1;
 
 	perf_tool__init(&ftool.tool, false);
-	session = __perf_session__new(NULL, &ftool.tool, false, host_env);
+	session = perf_session__new(/*data=*/NULL, &ftool.tool);
 	if (IS_ERR(session))
 		return -1;
 
@@ -174,7 +174,7 @@ static int test__nsinfo_boot_id(struct test_suite *test __maybe_unused,
 		goto out;
 	}
 
-	if (test_boot_id_feature_event(&live_env) < 0)
+	if (test_boot_id_feature_event() < 0)
 		goto out;
 
 	ret = TEST_OK;
diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index 8bba54bf345b..2e67923b6305 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -15,7 +15,6 @@
 
 #include "debug.h"
 #include "dso.h"
-#include "env.h"
 #include "machine.h"
 #include "map.h"
 #include "symbol.h"
@@ -468,7 +467,6 @@ static void free_sym_entries(struct sym_entry *entries, size_t nr)
 }
 
 struct sym_loader {
-	struct perf_env env;
 	struct machine *machine;
 	struct thread *thread;
 	struct map *map;
@@ -479,7 +477,6 @@ static void sym_loader__exit(struct sym_loader *l)
 	map__put(l->map);
 	thread__put(l->thread);
 	machine__delete(l->machine);
-	perf_env__exit(&l->env);
 }
 
 static int sym_loader__init(struct sym_loader *l, const char *filename, bool lazy)
@@ -488,9 +485,8 @@ static int sym_loader__init(struct sym_loader *l, const char *filename, bool laz
 	bool kernel;
 
 	memset(l, 0, sizeof(*l));
-	perf_env__init(&l->env);
 	symbol_conf.lazy_load_symbols = lazy;
-	l->machine = machine__new_host(&l->env);
+	l->machine = machine__new_host();
 	if (l->machine)
 		l->thread = machine__findnew_thread(l->machine, getpid(), getpid());
 	if (l->thread)
diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
index dfda71fc8a70..7e830c20ed68 100644
--- a/tools/perf/tests/symbols.c
+++ b/tools/perf/tests/symbols.c
@@ -18,18 +18,15 @@
 #include "tests.h"
 
 struct test_info {
-	struct perf_env host_env;
 	struct machine *machine;
 	struct thread *thread;
 };
 
 static int init_test_info(struct test_info *ti)
 {
-	perf_env__init(&ti->host_env);
-	ti->machine = machine__new_host(&ti->host_env);
+	ti->machine = machine__new_host();
 	if (!ti->machine) {
 		pr_debug("machine__new_host() failed!\n");
-		perf_env__exit(&ti->host_env);
 		return TEST_FAIL;
 	}
 
@@ -37,7 +34,6 @@ static int init_test_info(struct test_info *ti)
 	ti->thread = machine__findnew_thread(ti->machine, 100, 100);
 	if (!ti->thread) {
 		pr_debug("machine__findnew_thread() failed!\n");
-		perf_env__exit(&ti->host_env);
 		return TEST_FAIL;
 	}
 
@@ -48,7 +44,6 @@ static void exit_test_info(struct test_info *ti)
 {
 	thread__put(ti->thread);
 	machine__delete(ti->machine);
-	perf_env__exit(&ti->host_env);
 }
 
 struct dso_map {
diff --git a/tools/perf/util/debug.c b/tools/perf/util/debug.c
index b7095519419e..dfba9ddeacb7 100644
--- a/tools/perf/util/debug.c
+++ b/tools/perf/util/debug.c
@@ -312,10 +312,8 @@ void __dump_stack(FILE *file, void **stackdump, size_t stackdump_size)
 	pid_t pid = getpid();
 	struct machine *machine;
 	struct thread *thread = NULL;
-	struct perf_env host_env;
 
-	perf_env__init(&host_env);
-	machine = machine__new_live(&host_env, /*kernel_maps=*/false, pid);
+	machine = machine__new_live(/*kernel_maps=*/false, pid);
 
 	if (machine)
 		thread = machine__find_thread(machine, pid, pid);
@@ -328,7 +326,6 @@ void __dump_stack(FILE *file, void **stackdump, size_t stackdump_size)
 		 */
 		backtrace_symbols_fd(stackdump, stackdump_size, fileno(file));
 		machine__delete(machine);
-		perf_env__exit(&host_env);
 		return;
 	}
 #endif
@@ -355,7 +352,6 @@ void __dump_stack(FILE *file, void **stackdump, size_t stackdump_size)
 	}
 	thread__put(thread);
 	machine__delete(machine);
-	perf_env__exit(&host_env);
 }
 
 /* Obtain a backtrace and print it to stdout. */
diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index 15003ce2d053..8c8d04ca8695 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -14,6 +14,7 @@
 #include "cgroup.h"
 #include <api/fs/fs.h>
 #include <errno.h>
+#include <pthread.h>
 #include <sys/utsname.h>
 #include <stdlib.h>
 #include <string.h>
@@ -247,6 +248,22 @@ void free_cpu_domain_info(struct cpu_domain_map **cd_map, u32 schedstat_version,
 	zfree(&cd_map);
 }
 
+static struct perf_env __host_env = {
+#ifdef HAVE_LIBBPF_SUPPORT
+	.bpf_progs = {
+		.lock = __PERF_RWSEM_INITIALIZER,
+		.infos = RB_ROOT,
+		.btfs = RB_ROOT,
+	},
+#endif
+	.cgroups = {
+		.lock = __PERF_RWSEM_INITIALIZER,
+		.tree = RB_ROOT,
+	},
+	.kernel_is_64_bit = -1,
+	.lock = { .lock = __PERF_MUTEX_INITIALIZER },
+};
+
 void perf_env__exit(struct perf_env *env)
 {
 	int i, j;
@@ -316,6 +333,11 @@ void perf_env__init(struct perf_env *env)
 	mutex_init(&env->lock);
 }
 
+struct perf_env *host_env(void)
+{
+	return &__host_env;
+}
+
 static const char *uts_machine(void)
 {
 	static struct utsname uts;
@@ -324,27 +346,40 @@ static const char *uts_machine(void)
 	return uts.machine[0] != '\0' ? uts.machine : NULL;
 }
 
-static void perf_env__init_kernel_mode(struct perf_env *env)
+static int arch_is_64_bit(const char *arch)
 {
-	const char *arch = env->arch ?: uts_machine();
-	int is_64_bit;
-
 	if (arch) {
 		if (strstr(arch, "64") || strstr(arch, "s390x"))
-			is_64_bit = 1;
-		else
-			is_64_bit = 0;
-	} else {
-		/* Fallback if completely unresolvable (assume host-bitness) */
-		is_64_bit = (sizeof(void *) == 8) ? 1 : 0;
+			return 1;
+		return 0;
 	}
-	atomic_store_explicit(&env->kernel_is_64_bit, is_64_bit, memory_order_release);
+	/* Fallback if completely unresolvable (assume host-bitness) */
+	return (sizeof(void *) == 8) ? 1 : 0;
+}
+
+static void perf_env__init_kernel_mode(struct perf_env *env)
+{
+	const char *arch = env->arch ?: uts_machine();
+
+	atomic_store_explicit(&env->kernel_is_64_bit, arch_is_64_bit(arch), memory_order_release);
 }
 
 int perf_env__kernel_is_64_bit(struct perf_env *env)
 {
-	int is_64_bit = atomic_load_explicit(&env->kernel_is_64_bit, memory_order_acquire);
+	int is_64_bit;
+
+	if (!env || env == host_env()) {
+		static _Atomic int host_is_64_bit = -1;
+
+		is_64_bit = atomic_load_explicit(&host_is_64_bit, memory_order_acquire);
+		if (is_64_bit == -1) {
+			is_64_bit = arch_is_64_bit(uts_machine());
+			atomic_store_explicit(&host_is_64_bit, is_64_bit, memory_order_release);
+		}
+		return is_64_bit;
+	}
 
+	is_64_bit = atomic_load_explicit(&env->kernel_is_64_bit, memory_order_acquire);
 	if (is_64_bit != -1)
 		return is_64_bit;
 
@@ -395,7 +430,7 @@ const char *perf_env__os_release(struct perf_env *env)
 	 * If the os_release is not populated in the file, we do not want
 	 * to poison it with the host's release which would break guest checks.
 	 */
-	if (env->arch) {
+	if (env != host_env() && env->arch) {
 		release = NULL;
 		goto out;
 	}
@@ -443,7 +478,7 @@ const char *perf_env__boot_id(struct perf_env *env)
 	 * read or via HEADER_ARCH / HEADER_HOSTNAME), do not fall back to the
 	 * host's boot_id when boot_id is not populated in the file.
 	 */
-	if (env->offline || env->arch || env->hostname) {
+	if (env != host_env() && (env->offline || env->arch || env->hostname)) {
 		boot_id = NULL;
 		goto out;
 	}
@@ -466,6 +501,9 @@ bool perf_env__is_same_boot(struct perf_env *env)
 {
 	const char *env_boot_id;
 
+	if (env == host_env())
+		return true;
+
 	DO_ONCE(init_host_boot_id);
 	if (!host_boot_id)
 		return false;
@@ -485,6 +523,8 @@ int perf_env__set_cmdline(struct perf_env *env, int argc, const char *argv[])
 	int i;
 
 	/* do not include NULL termination */
+	zfree(&env->cmdline_argv);
+	env->nr_cmdline = 0;
 	env->cmdline_argv = calloc(argc, sizeof(char *));
 	if (env->cmdline_argv == NULL)
 		goto out_enomem;
@@ -909,7 +949,7 @@ uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
 {
 	uint16_t e_machine;
 
-	if (!env)
+	if (!env || env == host_env())
 		return __perf_env__e_machine_nocache(NULL, e_flags);
 
 	mutex_lock(&env->lock);
@@ -924,8 +964,22 @@ uint16_t perf_env__e_machine(struct perf_env *env, uint32_t *e_flags)
 	uint16_t e_machine;
 	uint32_t local_e_flags = 0;
 
-	if (!env)
-		return __perf_env__e_machine_nocache(NULL, e_flags);
+	if (!env || env == host_env()) {
+		static _Atomic uint16_t host_e_machine;
+		static _Atomic uint32_t host_e_flags;
+
+		e_machine = atomic_load_explicit(&host_e_machine, memory_order_acquire);
+		if (e_machine == EM_NONE) {
+			e_machine = __perf_env__e_machine_nocache(NULL, &local_e_flags);
+			atomic_store_explicit(&host_e_flags, local_e_flags, memory_order_relaxed);
+			atomic_store_explicit(&host_e_machine, e_machine, memory_order_release);
+		} else {
+			local_e_flags = atomic_load_explicit(&host_e_flags, memory_order_relaxed);
+		}
+		if (e_flags)
+			*e_flags = local_e_flags;
+		return e_machine;
+	}
 
 	e_machine = atomic_load_explicit(&env->e_machine, memory_order_acquire);
 	if (e_machine != EM_NONE) {
@@ -1213,15 +1267,10 @@ bool perf_env__is_x86_amd_cpu(struct perf_env *env)
 
 bool x86__is_amd_cpu(void)
 {
-	struct perf_env env = { .total_mem = 0, };
-	bool is_amd;
+	struct perf_env *env = host_env();
 
-	perf_env__init(&env);
-	perf_env__cpuid(&env);
-	is_amd = perf_env__is_x86_amd_cpu(&env);
-	perf_env__exit(&env);
-
-	return is_amd;
+	perf_env__cpuid(env);
+	return perf_env__is_x86_amd_cpu(env);
 }
 
 bool perf_env__is_x86_intel_cpu(struct perf_env *env)
@@ -1237,13 +1286,8 @@ bool perf_env__is_x86_intel_cpu(struct perf_env *env)
 
 bool x86__is_intel_cpu(void)
 {
-	struct perf_env env = { .total_mem = 0, };
-	bool is_intel;
+	struct perf_env *env = host_env();
 
-	perf_env__init(&env);
-	perf_env__cpuid(&env);
-	is_intel = perf_env__is_x86_intel_cpu(&env);
-	perf_env__exit(&env);
-
-	return is_intel;
+	perf_env__cpuid(env);
+	return perf_env__is_x86_intel_cpu(env);
 }
diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
index 9320941a1ae8..5749c331d810 100644
--- a/tools/perf/util/env.h
+++ b/tools/perf/util/env.h
@@ -226,6 +226,16 @@ const char *perf_env__cpuid(struct perf_env *env);
 int perf_env__nr_cpus_avail(struct perf_env *env);
 
 void perf_env__init(struct perf_env *env);
+
+/**
+ * host_env() - Return the singleton struct perf_env for the live host.
+ *
+ * Returns a pointer to the statically initialized global struct perf_env
+ * representing the live host.
+ *
+ * Return: Pointer to the live host's struct perf_env.
+ */
+struct perf_env *host_env(void);
 #ifdef HAVE_LIBBPF_SUPPORT
 bool __perf_env__insert_bpf_prog_info(struct perf_env *env,
 				      struct bpf_prog_info_node *info_node)
diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
index 52f8fa5f9a66..ac39ae07f9ff 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -687,7 +687,7 @@ static int write_event_desc(struct feat_fd *ff,
 static int write_cmdline(struct feat_fd *ff,
 			 struct evlist *evlist __maybe_unused)
 {
-	struct perf_env *env = &ff->ph->env;
+	struct perf_env *env = host_env();
 	char pbuf[MAXPATHLEN], *buf;
 	int i, ret, n;
 
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 5fbc5941a2bc..0ffe9425fae6 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -131,7 +131,7 @@ int machine__init(struct machine *machine, const char *root_dir, pid_t pid)
 	return err;
 }
 
-static struct machine *__machine__new_host(struct perf_env *host_env, bool kernel_maps)
+static struct machine *__machine__new_host(bool kernel_maps)
 {
 	struct machine *machine = malloc(sizeof(*machine));
 
@@ -147,13 +147,13 @@ static struct machine *__machine__new_host(struct perf_env *host_env, bool kerne
 		machine__delete(machine);
 		return NULL;
 	}
-	machine->env = host_env;
+	machine->env = host_env();
 	return machine;
 }
 
-struct machine *machine__new_host(struct perf_env *host_env)
+struct machine *machine__new_host(void)
 {
-	return __machine__new_host(host_env, /*kernel_maps=*/true);
+	return __machine__new_host(/*kernel_maps=*/true);
 }
 
 static int mmap_handler(const struct perf_tool *tool __maybe_unused,
@@ -173,9 +173,9 @@ static int machine__init_live(struct machine *machine, pid_t pid)
 						  mmap_handler, machine, true);
 }
 
-struct machine *machine__new_live(struct perf_env *host_env, bool kernel_maps, pid_t pid)
+struct machine *machine__new_live(bool kernel_maps, pid_t pid)
 {
-	struct machine *machine = __machine__new_host(host_env, kernel_maps);
+	struct machine *machine = __machine__new_host(kernel_maps);
 
 	if (!machine)
 		return NULL;
@@ -187,9 +187,9 @@ struct machine *machine__new_live(struct perf_env *host_env, bool kernel_maps, p
 	return machine;
 }
 
-struct machine *machine__new_kallsyms(struct perf_env *host_env)
+struct machine *machine__new_kallsyms(void)
 {
-	struct machine *machine = machine__new_host(host_env);
+	struct machine *machine = machine__new_host();
 	/*
 	 * FIXME:
 	 * 1) We should switch to machine__load_kallsyms(), i.e. not explicitly
diff --git a/tools/perf/util/machine.h b/tools/perf/util/machine.h
index 67d517742fb6..3c62f60654ae 100644
--- a/tools/perf/util/machine.h
+++ b/tools/perf/util/machine.h
@@ -179,9 +179,31 @@ struct thread *machine__findnew_guest_code(struct machine *machine, pid_t pid);
 void machines__set_id_hdr_size(struct machines *machines, u16 id_hdr_size);
 void machines__set_comm_exec(struct machines *machines, bool comm_exec);
 
-struct machine *machine__new_host(struct perf_env *host_env);
-struct machine *machine__new_kallsyms(struct perf_env *host_env);
-struct machine *machine__new_live(struct perf_env *host_env, bool kernel_maps, pid_t pid);
+/**
+ * machine__new_host() - Allocate and initialize a struct machine for the live
+ *                       host with kernel maps populated.
+ *
+ * Return: Pointer to the newly allocated struct machine, or NULL on failure.
+ */
+struct machine *machine__new_host(void);
+
+/**
+ * machine__new_kallsyms() - Allocate and initialize a struct machine for the
+ *                           live host and load /proc/kallsyms.
+ *
+ * Return: Pointer to the newly allocated struct machine, or NULL on failure.
+ */
+struct machine *machine__new_kallsyms(void);
+
+/**
+ * machine__new_live() - Allocate and initialize a struct machine for live
+ *                       inspection of @pid on the host.
+ * @kernel_maps: Whether to create kernel maps on the machine.
+ * @pid: Process ID whose mmap events should be synthesized.
+ *
+ * Return: Pointer to the newly allocated struct machine, or NULL on failure.
+ */
+struct machine *machine__new_live(bool kernel_maps, pid_t pid);
 int machine__init(struct machine *machine, const char *root_dir, pid_t pid);
 void machine__exit(struct machine *machine);
 void machine__delete_threads(struct machine *machine);
diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index aada1ca55b45..e8eed9f9dbaa 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -585,13 +585,8 @@ size_t default_breakpoint_len(void)
 #if defined(__i386__)
 	static int len;
 
-	if (len == 0) {
-		struct perf_env env = {};
-
-		perf_env__init(&env);
-		len = perf_env__kernel_is_64_bit(&env) ? sizeof(u64) : sizeof(long);
-		perf_env__exit(&env);
-	}
+	if (len == 0)
+		len = perf_env__kernel_is_64_bit(host_env()) ? sizeof(u64) : sizeof(long);
 	return len;
 #elif defined(__aarch64__)
 	return 4;
diff --git a/tools/perf/util/probe-event.c b/tools/perf/util/probe-event.c
index e3f8e3cd68c0..886e9b2604ad 100644
--- a/tools/perf/util/probe-event.c
+++ b/tools/perf/util/probe-event.c
@@ -74,14 +74,12 @@ int e_snprintf(char *str, size_t size, const char *format, ...)
 }
 
 static struct machine *host_machine;
-static struct perf_env host_env;
 
 /* Initialize symbol maps and path of vmlinux/modules */
 int init_probe_symbol_maps(bool user_only)
 {
 	int ret;
 
-	perf_env__init(&host_env);
 	symbol_conf.allow_aliases = true;
 	ret = symbol__init(NULL);
 	if (ret < 0) {
@@ -95,7 +93,7 @@ int init_probe_symbol_maps(bool user_only)
 	if (symbol_conf.vmlinux_name)
 		pr_debug("Use vmlinux: %s\n", symbol_conf.vmlinux_name);
 
-	host_machine = machine__new_host(&host_env);
+	host_machine = machine__new_host();
 	if (!host_machine) {
 		pr_debug("machine__new_host() failed.\n");
 		symbol__exit();
@@ -112,7 +110,6 @@ void exit_probe_symbol_maps(void)
 	machine__delete(host_machine);
 	host_machine = NULL;
 	symbol__exit();
-	perf_env__exit(&host_env);
 }
 
 static struct ref_reloc_sym *kernel_get_ref_reloc_sym(struct map **pmap)
diff --git a/tools/perf/util/rwsem.h b/tools/perf/util/rwsem.h
index 235bb63c92d0..260ecfcd1e66 100644
--- a/tools/perf/util/rwsem.h
+++ b/tools/perf/util/rwsem.h
@@ -18,6 +18,12 @@ context_lock_struct(rw_semaphore) {
 #endif
 };
 
+#if RWS_ERRORCHECK
+#define __PERF_RWSEM_INITIALIZER { .mtx = { .lock = __PERF_MUTEX_INITIALIZER } }
+#else
+#define __PERF_RWSEM_INITIALIZER { .lock = PTHREAD_RWLOCK_INITIALIZER }
+#endif
+
 int init_rwsem(struct rw_semaphore *sem);
 int exit_rwsem(struct rw_semaphore *sem);
 
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index d45846693a63..fd81369b44e5 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -151,8 +151,7 @@ static int ordered_events__deliver_event(struct ordered_events *oe,
 
 struct perf_session *__perf_session__new(struct perf_data *data,
 					 struct perf_tool *tool,
-					 bool trace_event_repipe,
-					 struct perf_env *host_env)
+					 bool trace_event_repipe)
 {
 	int ret = -ENOMEM;
 	struct perf_session *session = zalloc(sizeof(*session));
@@ -207,8 +206,7 @@ struct perf_session *__perf_session__new(struct perf_data *data,
 				symbol_conf.kallsyms_name = perf_data__kallsyms_name(data);
 		}
 	} else  {
-		assert(host_env != NULL);
-		session->machines.host.env = host_env;
+		session->machines.host.env = host_env();
 	}
 	if (session->evlist)
 		evlist__set_session(session->evlist, session);
diff --git a/tools/perf/util/session.h b/tools/perf/util/session.h
index 05ea2c1ee8c9..737c5d3e92f5 100644
--- a/tools/perf/util/session.h
+++ b/tools/perf/util/session.h
@@ -107,15 +107,31 @@ struct decomp {
 
 struct perf_tool;
 
+/**
+ * __perf_session__new() - Allocate and initialize a new struct perf_session.
+ * @data: Input/output perf_data descriptor, or NULL for a live host session.
+ * @tool: Event processing callbacks, or NULL.
+ * @trace_event_repipe: Whether to repipe trace event records to stdout.
+ *
+ * When @data is NULL, associates the session's host machine with host_env().
+ *
+ * Return: Pointer to the new session, or an ERR_PTR() on failure.
+ */
 struct perf_session *__perf_session__new(struct perf_data *data,
 					 struct perf_tool *tool,
-					 bool trace_event_repipe,
-					 struct perf_env *host_env);
+					 bool trace_event_repipe);
 
+/**
+ * perf_session__new() - Allocate and initialize a new struct perf_session.
+ * @data: Input/output perf_data descriptor, or NULL for a live host session.
+ * @tool: Event processing callbacks, or NULL.
+ *
+ * Return: Pointer to the new session, or an ERR_PTR() on failure.
+ */
 static inline struct perf_session *perf_session__new(struct perf_data *data,
 						     struct perf_tool *tool)
 {
-	return __perf_session__new(data, tool, /*trace_event_repipe=*/false, /*host_env=*/NULL);
+	return __perf_session__new(data, tool, /*trace_event_repipe=*/false);
 }
 
 void perf_session__delete(struct perf_session *session);
-- 
2.56.1.987.g2ec0ab4260-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292409;
	b=ssTDTqkYZRVTKoVXO3gNmG1XeiyFUaAydWjzuII6lq39sh1MYh+BNVu+zYmjg7Y6Z+B5
	 /oRwmMlOMMcfqr+yy4lw0pI6hl/0Q5pRF0Wk0Hf765wqj+Y7MSmVpZGkZgUlUJlqsWveQ
	 3qZ4dVV9CYM1+5Xu9bvANkYSpoxFQi0MmUbTq/lLTemhqD85s4fOYUcJVQshjPcz1yEyd
	 3QP2szdgs57KGcDHNnLX2TrzQSxiVTvjHE/L6AKEDJ6giL6Wpo148rocmQZal+88wSQZ0
	 yOIY9APVnUl/NyfbDfHkh+GAEIlqgNDtRLD0OYQXdIU4jN4fNUKMQmfpAJj12YteC0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ec4Bdo3JpaNNdjgrsIdz99Vvo5fe8tZ6MCX+kmi/uBw=;
	b=hRv9W+wJpkMwWdhN3pGfCznbODxKp0jn1793fFhtIKuXx4e+DTbnw8t8WcqQNmcTcdda
	 bd0qWfvisdaKrtsQSSzKGafnYXVsNiTQgmioEkvI0JqDlNfB7FzBu4PmBb6up1MeMi0D+
	 IqXRiU2gWEWIfnEEfhRX7aij3/7xUrmLeS0J9/jbmpQJvz395CZqwKTb7zm3SUKsURlXy
	 tiUsEdt5iPoFM0uxhJ6ODqfbR+Myc5sU2SLsUrpKFCFnQD0akdNHu2jIiLf+37c0DdBVg
	 0YcjzITJlCunxT6wQz16P1cB1pPGhjSSKeTcPgwoHnryZsL/YbjaHncIx8giV26+P8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kTNKglB1;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA065606A32C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA065606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kTNKglB1
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-574f8578e48so174535b6e.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292408; x=1797897208; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ec4Bdo3JpaNNdjgrsIdz99Vvo5fe8tZ6MCX+kmi/uBw=;
        b=kTNKglB1GZ4u6eQ55EXFgZrU5c51GdQhXPDL0bJt4xbPzLyASuxMxW3AoONBGPwh9w
         LR9H6dydRDVTaulk3hF3HCnAVdauEwKZCwWblnANdnk0Z6WpLCRun0ObGOd8ql7TgQFm
         lvuvrCXLzlJkyykSq5LSiXMkXuC6/tI25NptvR2EPzd9FxDFMFrfzZD7YHWz9jazrCq5
         slOrby3k8fnEbKVl+gbgmy6xFQyrqh56R72ppGql+S2JWT764jka1YfwKz1xjh/Gz8Xk
         ccLIPpjTJJ0rFTpMQzhw1Uk8vcUxtaYc5LpFoNYunutScwluTjcwlLuLdP4c/X3DH6/y
         nF5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292408; x=1797897208;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ec4Bdo3JpaNNdjgrsIdz99Vvo5fe8tZ6MCX+kmi/uBw=;
        b=V5B3+rw0OxFKtj4ug4YofpObEWrjgjpniV4ppnCGZSGs/B15iZvDyOEyihERIMFgwY
         u3jgkJuq3BSuzH+ebGKtDLfgJcvNkVY9Xb0w+Vk4g9IYfiMH3d6/IUZxVhIOQbQTMJ3H
         VRwCsfbYYJoqjbRrbI/ufeokc5CLTJNgnaMuzFlaK8/gFH8TMawxQWFHsNcXsZYEyzTo
         lq6ca8uisFKPJP5rWANVJAkZEJh+Jn2la24zdRv4JjLFvMkCBDeB1jBoLyeetgusaaJm
         nRT50c+SWItAyuf24lb5Jn/OLcDY3hQx4cocpQJcefKBf4vYAGshAPnTMBb7VkmFzQlp
         hcrw==
X-Forwarded-Encrypted: i=1; AL+hErFfmfQFyQfK0Ap357HRYbXezVdJZmOKn7pfE0KrXpEDLa3KM86dWKJLqYPLcIuxZo4x8c8fjUJVo4ewQwDHa5mH@vger.kernel.org
X-Gm-Message-State: APuU4Z/6TBsO17LN4ihiQ0MjISjnVtRSM76yLA81cLXopxJPTfaz51a5
	pvbScCUZx+UfB6QcTmKwI8UCJJl2Y/Ki3QViSnndACQ6Raxaf/fPxtXLK9CPBXJMLi8NfBuLXA6
	ediTzmVmsYQ==
X-Received: from oibbu21.prod.google.com ([2002:a05:6808:2155:b0:56e:4664:e4f0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c1b4:b0:575:39f9:df77
 with SMTP id 5614622812f47-57fedd8ba07mr9115214b6e.55.1797292407559; Mon, 14
 Dec 2026 15:53:27 -0800 (PST)
Date: Mon, 14 Dec 2026 15:53:00 -0800
In-Reply-To: <20261214235301.2946772-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214235301.2946772-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235301.2946772-9-irogers@google.com>
Subject: [PATCH v2 8/9] perf stat bperf cgroup: Use bpf_iter_num to scale
 beyond 128 events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

bperf_cgroup.bpf.c was capped at BPERF_CGROUP__MAX_EVENTS = 128 because
larger bounded loops hit BPF verifier instruction and state limits.

Add open-coded numeric iterator support (bpf_iter_num_new/next/destroy,
Linux 6.4+) in on_cgrp_switch/trigger_read to raise the cap to 1024 with
an inlined process_event() loop, alongside separate kfunc-free
on_cgrp_switch_legacy/trigger_read_legacy entry points capped at 128
events. Guard iterator compilation with #ifdef bpf_for for
LIBBPF_DYNAMIC=1 builds against libbpf 1.0/1.1, and ensure
bpf_skel.mak appends a complete struct bpf_iter_num definition when
vmlinux.h comes from a pre-6.4 kernel (GEN_VMLINUX_H=1) so BTF emits
BTF_KIND_STRUCT rather than BTF_KIND_FWD and kfunc resolution still
succeeds when the binary runs on Linux 6.4+. Also divide before
multiplying in setup_rodata() so sizing the events map does not overflow
32-bit int with up to 1024 events per cgroup.

Expose bperf_cgroup__max_events() (quietly probing vmlinux BTF plus a
minimal program load so kernels without BTF, with bpf_jit_enable=0,
CONFIG_BPF_JIT=n, or without arch kfunc JIT support fall back cleanly to
the kfunc-free legacy programs, with a 0 stub when HAVE_BPF_SKEL is
disabled) for builtin-stat.c and test_max_events_program_load().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/bpf_skel.mak                     |   4 +
 tools/perf/builtin-stat.c                   |  19 ++-
 tools/perf/util/bpf_counter.h               |   7 +
 tools/perf/util/bpf_counter_cgroup.c        | 138 ++++++++++++++++++--
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 104 ++++++++++++---
 tools/perf/util/bpf_skel/bperf_cgroup.h     |  20 ++-
 6 files changed, 251 insertions(+), 41 deletions(-)

diff --git a/tools/perf/bpf_skel.mak b/tools/perf/bpf_skel.mak
index d21b84da2e05..fce6fa53e30e 100644
--- a/tools/perf/bpf_skel.mak
+++ b/tools/perf/bpf_skel.mak
@@ -94,6 +94,10 @@ ifeq ($(VMLINUX_H_FILE),)
 else
 	$(Q)cp "$(VMLINUX_H_FILE)" $@
 endif
+	$(Q)if ! grep -q -E 'struct bpf_iter_num \{|#include <linux/bpf\.h>' $@; then \
+		chmod u+w $@ && \
+		printf '\n#ifndef __PERF_BPF_ITER_NUM_H__\n#define __PERF_BPF_ITER_NUM_H__\nstruct bpf_iter_num {\n\tunsigned long long opaque;\n} __attribute__((aligned(8)));\n#endif\n' >> $@; \
+	fi
 
 # Consolidated Pattern rule for $(dir)/bpf_skel/
 $(SKEL_TMP_OUT)/%.bpf.o: $(srctree)/tools/perf/$(dir)/bpf_skel/%.bpf.c $(LIBBPF_HDRS) $(VMLINUX_H) $(OUTPUT)PERF-VERSION-FILE util/bpf_skel/perf_version.h
diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 2647878b8711..90fbb2f6cdc5 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -97,10 +97,6 @@
 #include <perf/evlist.h>
 #include <internal/threadmap.h>
 
-#ifdef HAVE_BPF_SKEL
-#include "util/bpf_skel/bperf_cgroup.h"
-#endif
-
 #define DEFAULT_SEPARATOR	" "
 #define FREEZE_ON_SMI_PATH	"bus/event_source/devices/cpu/freeze_on_smi"
 
@@ -2923,12 +2919,15 @@ int cmd_stat(int argc, const char **argv)
 		}
 	}
 #ifdef HAVE_BPF_SKEL
-	if (target.use_bpf && nr_cgroups &&
-	    (evlist__nr_entries(evsel_list) / nr_cgroups) > BPERF_CGROUP__MAX_EVENTS) {
-		pr_warning("Disabling BPF counters due to more events (%d) than the max (%d)\n",
-			   evlist__nr_entries(evsel_list) / nr_cgroups,
-			   BPERF_CGROUP__MAX_EVENTS);
-		target.use_bpf = false;
+	if (target.use_bpf && nr_cgroups) {
+		int max_events = bperf_cgroup__max_events();
+
+		if ((evlist__nr_entries(evsel_list) / nr_cgroups) > max_events) {
+			pr_warning("Disabling BPF counters due to more events (%d) than the max (%d)\n",
+				   evlist__nr_entries(evsel_list) / nr_cgroups,
+				   max_events);
+			target.use_bpf = false;
+		}
 	}
 #endif // HAVE_BPF_SKEL
 	evlist__warn_user_requested_cpus(evsel_list, target.cpu_list);
diff --git a/tools/perf/util/bpf_counter.h b/tools/perf/util/bpf_counter.h
index 658d8e7d507e..4a2653c9b265 100644
--- a/tools/perf/util/bpf_counter.h
+++ b/tools/perf/util/bpf_counter.h
@@ -33,6 +33,8 @@ int bpf_counter__install_pe(struct evsel *evsel, int cpu_map_idx, int fd);
 
 int bperf_trigger_reading(int prog_fd, int cpu);
 void set_max_rlimit(void);
+/* Max events per cgroup supported by bperf_cgroup on the running kernel. */
+int bperf_cgroup__max_events(void);
 
 #else /* HAVE_BPF_SKEL */
 
@@ -70,6 +72,11 @@ static inline int bpf_counter__install_pe(struct evsel *evsel __maybe_unused,
 	return 0;
 }
 
+static inline int bperf_cgroup__max_events(void)
+{
+	return 0;
+}
+
 #endif /* HAVE_BPF_SKEL */
 
 #endif /* __PERF_BPF_COUNTER_H */
diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 92729c7c6b22..6491fd475c09 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -19,6 +19,7 @@
 #include <linux/perf_event.h>
 #include <api/fs/fs.h>
 #include <bpf/bpf.h>
+#include <bpf/btf.h>
 #include <perf/bpf_perf.h>
 
 #include "affinity.h"
@@ -130,9 +131,10 @@ static inline int bperf_cgrp__cpu_slot(struct perf_cpu cpu)
 
 static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 {
+	int num_events = evlist_size / nr_cgroups;
 	int map_size, total_cpus = cpu__max_cpu().cpu;
 
-	sk->rodata->num_events = evlist_size / nr_cgroups;
+	sk->rodata->num_events = num_events;
 
 	if (cgroup_is_v2("perf_event") > 0)
 		sk->rodata->use_cgroup_v2 = 1;
@@ -140,7 +142,7 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 	BUG_ON(evlist_size % nr_cgroups != 0);
 
 	/* we need one copy of events per cpu for reading */
-	map_size = total_cpus * evlist_size / nr_cgroups;
+	map_size = total_cpus * num_events;
 	bpf_map__set_max_entries(sk->maps.events, map_size);
 	bpf_map__set_max_entries(sk->maps.cgrp_idx, nr_cgroups);
 	/*
@@ -159,6 +161,116 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 	bpf_map__set_max_entries(sk->maps.cgrp_readings, map_size);
 }
 
+static bool bperf_use_iter;
+
+static void bperf_cgrp__select_progs(struct bperf_cgroup_bpf *sk, bool use_iter)
+{
+	bpf_program__set_autoload(sk->progs.on_cgrp_switch, use_iter);
+	bpf_program__set_autoload(sk->progs.trigger_read, use_iter);
+	bpf_program__set_autoload(sk->progs.on_cgrp_switch_legacy, !use_iter);
+	bpf_program__set_autoload(sk->progs.trigger_read_legacy, !use_iter);
+}
+
+static struct bpf_program *
+bperf_cgrp__on_switch_prog(struct bperf_cgroup_bpf *sk)
+{
+	return bperf_use_iter ? sk->progs.on_cgrp_switch :
+				sk->progs.on_cgrp_switch_legacy;
+}
+
+static struct bpf_program *
+bperf_cgrp__trigger_prog(struct bperf_cgroup_bpf *sk)
+{
+	return bperf_use_iter ? sk->progs.trigger_read :
+				sk->progs.trigger_read_legacy;
+}
+
+/* Kernel-internal errno 524 returned by verifier when kfuncs lack JIT. */
+#define BPERF_BPF_KFUNC_UNSUPP 524
+
+/*
+ * Probe whether bpf_iter_num kfuncs are usable at runtime (requires libbpf
+ * >= 1.2 at build time, Linux 6.4+ vmlinux BTF, BPF JIT enabled, and arch
+ * kfunc JIT support). A minimal load probe catches bpf_jit_enable=0 and
+ * architectures where bpf_add_kfunc_call() rejects kfuncs with -ENOTSUPP.
+ */
+static bool bperf_cgrp__probe_iter(void)
+{
+	struct btf *btf;
+	struct bperf_cgroup_bpf *probe_skel = NULL;
+	libbpf_print_fn_t prev_print;
+	bool has_sym, ok = false;
+	int err;
+
+	prev_print = libbpf_set_print(NULL);
+	btf = btf__load_vmlinux_btf();
+	has_sym = !IS_ERR_OR_NULL(btf) &&
+		  btf__find_by_name_kind(btf, "bpf_iter_num_new",
+					 BTF_KIND_FUNC) > 0;
+	if (!IS_ERR_OR_NULL(btf))
+		btf__free(btf);
+	if (!has_sym)
+		goto out;
+
+	set_max_rlimit();
+
+	probe_skel = bperf_cgroup_bpf__open();
+	if (!probe_skel)
+		goto out;
+
+	if (!probe_skel->rodata->has_bpf_iter_num) {
+		pr_debug("bperf_cgroup: built without bpf_iter_num support\n");
+		goto out;
+	}
+
+	probe_skel->rodata->num_events = 1;
+	if (cgroup_is_v2("perf_event") > 0)
+		probe_skel->rodata->use_cgroup_v2 = 1;
+
+	bpf_program__set_autoload(probe_skel->progs.on_cgrp_switch, true);
+	bpf_program__set_autoload(probe_skel->progs.trigger_read, false);
+	bpf_program__set_autoload(probe_skel->progs.on_cgrp_switch_legacy,
+				  false);
+	bpf_program__set_autoload(probe_skel->progs.trigger_read_legacy, false);
+
+	err = bperf_cgroup_bpf__load(probe_skel);
+	if (err == 0) {
+		ok = true;
+	} else if (err == -EPERM) {
+		/*
+		 * Unprivileged caller: report iterator cap so cmd_stat() does
+		 * not print a misleading 128-event limit warning and lets the
+		 * main BPF load surface the permission failure.
+		 */
+		pr_debug("bperf_cgroup: bpf_iter_num probe hit permission error (%d)\n",
+			 err);
+		ok = true;
+	} else if (err == -BPERF_BPF_KFUNC_UNSUPP || err == -EOPNOTSUPP) {
+		pr_debug("bperf_cgroup: kernel does not support bpf_iter_num kfuncs (%d)\n",
+			 err);
+	} else {
+		pr_debug("bperf_cgroup: bpf_iter_num probe load failed (%d)\n",
+			 err);
+	}
+
+out:
+	bperf_cgroup_bpf__destroy(probe_skel);
+	libbpf_set_print(prev_print);
+	return ok;
+}
+
+int bperf_cgroup__max_events(void)
+{
+	static int max_events;
+
+	if (!max_events) {
+		bperf_use_iter = bperf_cgrp__probe_iter();
+		max_events = bperf_use_iter ? BPERF_CGROUP__MAX_EVENTS :
+					      BPERF_CGROUP__MAX_EVENTS_LEGACY;
+	}
+	return max_events;
+}
+
 static void test_max_events_program_load(void)
 {
 #ifndef NDEBUG
@@ -166,19 +278,27 @@ static void test_max_events_program_load(void)
 	 * Test that the program verifies with the maximum number of events. If
 	 * this test fails unfortunately perf needs recompiling with a lower
 	 * BPERF_CGROUP__MAX_EVENTS to avoid BPF verifier issues.
+	 *
+	 * Verification depends only on rodata->num_events and use_cgroup_v2, so
+	 * leave per-CPU/hash maps at minimal max_entries to avoid large
+	 * transient per-CPU allocations when nr_cgroups is high.
 	 */
-	int err, max_events = BPERF_CGROUP__MAX_EVENTS * nr_cgroups;
+	int max_per_cgrp = bperf_cgroup__max_events();
+	int err;
 	struct bperf_cgroup_bpf *test_skel = bperf_cgroup_bpf__open();
 
 	if (!test_skel) {
 		pr_err("Failed to open cgroup skeleton\n");
 		return;
 	}
-	setup_rodata(test_skel, max_events);
+	test_skel->rodata->num_events = max_per_cgrp;
+	if (cgroup_is_v2("perf_event") > 0)
+		test_skel->rodata->use_cgroup_v2 = 1;
+	bperf_cgrp__select_progs(test_skel, bperf_use_iter);
 	err = bperf_cgroup_bpf__load(test_skel);
 	if (err) {
 		pr_err("Failed to load cgroup skeleton with max events %d.\n",
-			BPERF_CGROUP__MAX_EVENTS);
+		       max_per_cgrp);
 	}
 	bperf_cgroup_bpf__destroy(test_skel);
 #endif
@@ -206,6 +326,7 @@ static int bperf_load_program(struct evlist *evlist)
 	if (err)
 		return err;
 
+	bperf_cgroup__max_events();
 	test_max_events_program_load();
 
 	skel = bperf_cgroup_bpf__open();
@@ -215,6 +336,7 @@ static int bperf_load_program(struct evlist *evlist)
 		goto out;
 	}
 	setup_rodata(skel, evlist__nr_entries(evlist));
+	bperf_cgrp__select_progs(skel, bperf_use_iter);
 
 	err = bperf_cgroup_bpf__load(skel);
 	if (err) {
@@ -294,7 +416,7 @@ static int bperf_load_program(struct evlist *evlist)
 	}
 
 	perf_cpu_map__for_each_cpu(cpu, i, evlist__core(evlist)->all_cpus) {
-		link = bpf_program__attach_perf_event(skel->progs.on_cgrp_switch,
+		link = bpf_program__attach_perf_event(bperf_cgrp__on_switch_prog(skel),
 						      FD(cgrp_switch, i));
 		if (IS_ERR(link)) {
 			pr_err("Failed to attach cgroup program\n");
@@ -307,7 +429,7 @@ static int bperf_load_program(struct evlist *evlist)
 	 * bperf uses BPF_PROG_TEST_RUN to get accurate reading. Check
 	 * whether the kernel support it
 	 */
-	prog_fd = bpf_program__fd(skel->progs.trigger_read);
+	prog_fd = bpf_program__fd(bperf_cgrp__trigger_prog(skel));
 	err = bperf_trigger_reading(prog_fd, 0);
 	if (err) {
 		pr_warning("The kernel does not support test_run for raw_tp BPF programs.\n"
@@ -355,7 +477,7 @@ static int bperf_cgrp__sync_counters(struct evlist *evlist)
 {
 	struct perf_cpu cpu;
 	unsigned int idx;
-	int prog_fd = bpf_program__fd(skel->progs.trigger_read);
+	int prog_fd = bpf_program__fd(bperf_cgrp__trigger_prog(skel));
 	int ret = 0;
 
 	perf_cpu_map__for_each_cpu(cpu, idx, evlist__core(evlist)->all_cpus) {
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index a0438f9861fd..1c42f1239489 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -79,6 +79,7 @@ struct {
 	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
 	__uint(key_size, sizeof(__u32));
 	__uint(value_size, sizeof(struct bperf_cgroup_val));
+	__uint(max_entries, 1);
 } cgrp_readings SEC(".maps");
 
 /* new kernel cgroup definition */
@@ -97,6 +98,12 @@ const volatile __u32 num_events = 1;
 const volatile __u32 cgrp_cache_mask;
 const volatile int use_cgroup_v2 = 0;
 
+#ifdef bpf_for
+const int has_bpf_iter_num SEC(".rodata") = 1;
+#else
+const int has_bpf_iter_num SEC(".rodata") = 0;
+#endif
+
 int enabled = 0;
 int reading;
 int perf_subsys_id = -1;
@@ -484,7 +491,7 @@ __noinline int bperf_process_event_legacy(struct bperf_cpu_state *state,
 {
 	__u32 cgrp_cnt;
 
-	if (!state || idx >= BPERF_CGROUP__MAX_EVENTS)
+	if (!state || idx >= BPERF_CGROUP__MAX_EVENTS_LEGACY)
 		return 0;
 
 	cgrp_cnt = state->anc.cnt;
@@ -495,9 +502,51 @@ __noinline int bperf_process_event_legacy(struct bperf_cpu_state *state,
 	return 0;
 }
 
-static __always_inline int bperf_cgroup_count(bool allow_insert)
+static __always_inline void
+bperf_cgroup_loop_legacy(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+			 __u32 base, __u32 skip_idx, __u64 delta_ena)
+{
+	__u32 idx;
+
+	state->anc.cnt = cgrp_cnt;
+
+	for (idx = 0; idx < BPERF_CGROUP__MAX_EVENTS_LEGACY; idx++) {
+		barrier_var(idx);
+		if (idx == num_events)
+			break;
+		if (idx == skip_idx)
+			continue;
+
+		bperf_process_event_legacy(state, base, idx, delta_ena);
+	}
+}
+
+#ifdef bpf_for
+static __always_inline void
+bperf_cgroup_loop_iter(struct bperf_cpu_state *state, __u32 cgrp_cnt,
+		       __u32 base, __u32 skip_idx, __u64 delta_ena)
+{
+	struct bpf_iter_num it;
+	int *p;
+
+	bpf_iter_num_new(&it, 0, num_events);
+	while ((p = bpf_iter_num_next(&it)) != NULL) {
+		__u32 idx = *p;
+
+		barrier_var(idx);
+		if (idx >= BPERF_CGROUP__MAX_EVENTS)
+			break;
+		if (idx == skip_idx)
+			continue;
+
+		process_event(state, cgrp_cnt, base, idx, delta_ena);
+	}
+	bpf_iter_num_destroy(&it);
+}
+#endif
+
+static __always_inline int bperf_cgroup_count(bool allow_insert, bool use_iter)
 {
-	register __u32 idx = 0;  /* to have it in a register to pass BPF verifier */
 	__u32 zero = 0;
 	__u32 cpu = bpf_get_smp_processor_id();
 	__u32 base = cpu * num_events;
@@ -549,8 +598,6 @@ static __always_inline int bperf_cgroup_count(bool allow_insert)
 		state->ref_ok = 0;
 	}
 
-	state->anc.cnt = cgrp_cnt;
-
 	/* Snapshot once so begin/end seqlock increments always stay paired. */
 	seqlock = cgrp_cnt && reading;
 	barrier_var(seqlock);
@@ -562,15 +609,16 @@ static __always_inline int bperf_cgroup_count(bool allow_insert)
 		process_event_val(state, cgrp_cnt, ref_idx, delta_ena,
 				  &ref_val);
 
-	for ( ; idx < BPERF_CGROUP__MAX_EVENTS; idx++) {
-		barrier_var(idx);
-		if (idx == num_events)
-			break;
-		if (idx == ref_idx)
-			continue;
-
-		bperf_process_event_legacy(state, base, idx, delta_ena);
-	}
+#ifdef bpf_for
+	if (use_iter)
+		bperf_cgroup_loop_iter(state, cgrp_cnt, base, ref_idx,
+				       delta_ena);
+	else
+		bperf_cgroup_loop_legacy(state, cgrp_cnt, base, ref_idx,
+					 delta_ena);
+#else
+	bperf_cgroup_loop_legacy(state, cgrp_cnt, base, ref_idx, delta_ena);
+#endif
 
 	if (cgrp_cnt)
 		end_cgrp_runtime(state, cgrp_cnt, delta_ena, seqlock);
@@ -581,13 +629,37 @@ static __always_inline int bperf_cgroup_count(bool allow_insert)
 SEC("perf_event")
 int BPF_PROG(on_cgrp_switch)
 {
-	return bperf_cgroup_count(true);
+#ifdef bpf_for
+	return bperf_cgroup_count(true, true);
+#else
+	return 0;
+#endif
 }
 
 SEC("raw_tp/sched_switch")
 int BPF_PROG(trigger_read)
 {
-	return bperf_cgroup_count(false);
+#ifdef bpf_for
+	return bperf_cgroup_count(false, true);
+#else
+	return 0;
+#endif
+}
+
+/*
+ * Legacy kfunc-free entry points used on pre-6.4 kernels or when BPF JIT /
+ * kfunc calls are unavailable (e.g. bpf_jit_enable=0, 32-bit ARM/MIPS).
+ */
+SEC("perf_event")
+int BPF_PROG(on_cgrp_switch_legacy)
+{
+	return bperf_cgroup_count(true, false);
+}
+
+SEC("raw_tp/sched_switch")
+int BPF_PROG(trigger_read_legacy)
+{
+	return bperf_cgroup_count(false, false);
 }
 
 char LICENSE[] SEC("license") = "Dual BSD/GPL";
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.h b/tools/perf/util/bpf_skel/bperf_cgroup.h
index 1d2b1a8e133a..37ef80a27037 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.h
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.h
@@ -3,14 +3,20 @@
 #ifndef __BPERF_CGROUP_H
 #define __BPERF_CGROUP_H
 
-// These constants impact code size of bperf_cgroup.bpf.c that may result in BPF
-// verifier issues. They are exposed to control the size and also to disable BPF
-// counters when the number of user events is too large.
+/*
+ * These constants bound the per-CPU state map size and loop bounds in
+ * bperf_cgroup.bpf.c. Kernels with open-coded BPF numeric iterators
+ * (bpf_iter_num_new, Linux 6.4+) verify up to BPERF_CGROUP__MAX_EVENTS in
+ * O(1) verifier states; older kernels fall back to a bounded loop capped at
+ * BPERF_CGROUP__MAX_EVENTS_LEGACY.
+ */
 
-// max cgroup hierarchy level: arbitrary
-#define BPERF_CGROUP__MAX_LEVELS  10
-// max events per cgroup: arbitrary
-#define BPERF_CGROUP__MAX_EVENTS  128
+/* max cgroup hierarchy level: arbitrary */
+#define BPERF_CGROUP__MAX_LEVELS        10
+/* max events per cgroup when bpf_iter_num_new is available */
+#define BPERF_CGROUP__MAX_EVENTS        1024
+/* max events per cgroup on older kernels using the bounded loop fallback */
+#define BPERF_CGROUP__MAX_EVENTS_LEGACY 128
 
 /**
  * struct bperf_cgrp_ancestors - Cached monitored ancestor cgroups for a leaf.
-- 
2.56.1.987.g2ec0ab4260-goog


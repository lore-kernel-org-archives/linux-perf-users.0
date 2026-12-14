Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292393;
	b=LJuamp1NosSriYDW4dpaOM8KU73OURnTpkFM+L9UBNB0fJ9IBCN4S+aFsiNaByuNr0tk
	 11Ooi0k/InV9tPAjKSSaR5wLKEiJPcOSuKoQ+tHlJuyixydGN8qM7SesfhKy0NDP9t6t6
	 q0+55p6jWByrsIKqgxOn4Edzqek6I2QhJpHKUNUduEo9HCYKHj9JBwn9/BLm733dE4Ev2
	 Lt+CIF1ZLVtHhcHBYUEAnfa3N3Np2ZRLiFrMQaCN7q/FT8I5fS2zR/pUwc942yy1FNpyJ
	 RiA5lvIMB0C41+jVeeg1YStV86KBtlNClXVBDBVKPnBGYJ9yFN0c18spI3r5PvGXXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
	b=yodiLp+zjC6GhaScFlmVyzKYlUXYM7ZpnqRkzjT5TLN/U9/nfE/n9m/vpe6x3w9jyGF8
	 irWDcWfvO3SPLSril1Zr6Z18p3EkGKokYBEQr6B7lIgy9hdCIO39VO/TGXPCoMCubSmMU
	 0fVlNeYX9vNdHUUWik15m2KtSv8avVG4bHBshZ4X3+rDNsaLgM6cubre1lIBb7btAkY25
	 MNtRjQYuKSSMPfXQ7RlRUky83XlXRTv0kfm1skXQSwTIB/jH/3EnuTu3fPoOCPBymIqJx
	 uh808XmsOjk5pEjgXOHVCZXHpC0hmAWtKfuWLAKCFgyM0CDPds+/Vr40czfHgHpXFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWpriawP;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DDC606A332
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DDC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FWpriawP
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so128988eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292392; x=1797897192; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
        b=FWpriawPQ8qtD6eZjyHNux/OgmE2GOTGCk+yuaSJbjQmGbgrK3HLDVHUVXL6USReWU
         KaIiVaggOJ4CcT/KE6f8Q20IDDX4Bay0K9w8THypCJU/bajeiBJ6H4Ov/ZeZU2llDdoa
         KOp8ch/HYfBEzv7u9YUQbUpjfzFpYcpqs4gXv/HPekne7ntwlGdJi9MDblTQ16tXCkGB
         1o+Ejpk5aRw6GZp1MeWygkZ4Z9kb51XyeTYp+El1D+dZkU9csB4M4ub4ab+g6u+pk94H
         piG5sSVeTNtrAYxfalwNHfs4oo27WPyKd3tXTnNeKWxFxWDy96FPPZ7wFdpTi+Rc7b3A
         ypfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292392; x=1797897192;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
        b=HHPszPMRbBjri4g8oWQbW+YP8ShGYUTcrfPfRXXXlHPRo4opz/BO8A+dRQbnHQzzCg
         bhH/eqEnn3D6Xjre8Ezo1cWDxBtGfyYEATU1lYdyvrSTEATXa5tr9q+6Vqydtr0xiJMu
         ixijEM8Cm1A0oQyyA+RX6ki/H7H8l5jiWp1y4eGcx8xPFyxfifpAi21aiPwB7ADkkdL4
         6KOEeOBlbYxbQl8GYqZv+FqlmM4LySnEjs9xx68O9jiujItNZYk3LCnFdx0TZW9VBsDx
         uHwBKXrY7R13V4c8qJ/0WuTxU/+qeXDO1ii1h9NDmj8KG7j4AHZSUprZWeZse6SVt8de
         wE/A==
X-Forwarded-Encrypted: i=1; AL+hErHd06BbioSrS4JEkaSzwJ3Sjp3MmiLG+pce6zF8cTNlViBWnsd0rImvIhkIQ0j3cVWBe4GtOQwLJe5bOQ6Z7XF6@vger.kernel.org
X-Gm-Message-State: AB4q+uGvppCWFaqYQOo3G+PhB2f3Gc4q3cDIpEwkOwe3pGhrHrEgmnLZ
	Kjyqnmz9TFvtpN7M8jHXKIONLUjy8tbJcWRkcDI8nirUs22jWuEAkhyAFAb3vLxBo3gmDzQX9xa
	jT0jMVNX5rA==
X-Received: from dycmc11-n1.prod.google.com ([2002:a05:693c:220b:10b0:386:9ad3:91d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4341:b0:36d:be15:2dd6
 with SMTP id 5a478bee46e88-38a3eb0f61fmr900880eec.11.1797292391772; Mon, 14
 Dec 2026 15:53:11 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:54 -0800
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
Message-ID: <20261214235301.2946772-3-irogers@google.com>
Subject: [PATCH v2 2/9] perf stat bperf cgroup: Transpose events
 perf_event_array to per-CPU contiguous layout
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, the events BPF_MAP_TYPE_PERF_EVENT_ARRAY was indexed by
`idx * num_cpus + cpu`, striding across `num_cpus * sizeof(void *)`
bytes on every event read in the hot loop (e.g. a 1-2 KB stride on
128-256 CPU servers, touching a separate cache line per event).

Transpose the layout to `cpu * num_events + idx` so all event
pointers for a CPU are packed contiguously (8 pointers per 64-byte
cache line), and remove the now-unused `num_cpus` rodata variable.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c        |  7 +++----
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 11 +++++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 43eaa405c7b4..79ae64adb466 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -47,7 +47,6 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 {
 	int map_size, total_cpus = cpu__max_cpu().cpu;
 
-	sk->rodata->num_cpus = total_cpus;
 	sk->rodata->num_events = evlist_size / nr_cgroups;
 
 	if (cgroup_is_v2("perf_event") > 0)
@@ -99,7 +98,7 @@ static int bperf_load_program(struct evlist *evlist)
 	struct cgroup *cgrp, *leader_cgrp;
 	unsigned int i;
 	struct perf_cpu cpu;
-	int total_cpus = cpu__max_cpu().cpu;
+	int num_events;
 	int map_fd, prog_fd, err;
 
 	set_max_rlimit();
@@ -108,6 +107,7 @@ static int bperf_load_program(struct evlist *evlist)
 		pr_err("Invalid cgroup or event count\n");
 		return -EINVAL;
 	}
+	num_events = evlist__nr_entries(evlist) / nr_cgroups;
 
 	test_max_events_program_load();
 
@@ -146,7 +146,7 @@ static int bperf_load_program(struct evlist *evlist)
 			map_fd = bpf_map__fd(skel->maps.events);
 			perf_cpu_map__for_each_cpu(cpu, j, evsel->core.cpus) {
 				int fd = FD(evsel, j);
-				__u32 idx = evsel->core.idx * total_cpus + cpu.cpu;
+				__u32 idx = cpu.cpu * num_events + evsel->core.idx;
 
 				bpf_map_update_elem(map_fd, &idx, &fd, BPF_ANY);
 			}
@@ -180,7 +180,6 @@ static int bperf_load_program(struct evlist *evlist)
 	 */
 	{
 		struct evsel *leader;
-		int num_events = evlist__nr_entries(evlist) / nr_cgroups;
 
 		evlist__for_each_entry(evlist, evsel) {
 			leader = evlist__find_evsel(evlist, evsel->core.idx % num_events);
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index 79be507e9518..db1593c27e80 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -10,7 +10,10 @@
 // NOTE: many of map and global data will be modified before loading
 //       from the userspace (perf tool) using the skeleton helpers.
 
-// single set of global perf events to measure
+/*
+ * Single set of global perf events to measure, laid out contiguously per CPU
+ * at [cpu * num_events, (cpu + 1) * num_events).
+ */
 struct {
 	__uint(type, BPF_MAP_TYPE_PERF_EVENT_ARRAY);
 	__uint(key_size, sizeof(__u32));
@@ -54,7 +57,6 @@ struct cgroup___old {
 } __attribute__((preserve_access_index));
 
 const volatile __u32 num_events = 1;
-const volatile __u32 num_cpus = 1;
 const volatile int use_cgroup_v2 = 0;
 
 int enabled = 0;
@@ -146,6 +148,7 @@ static int bperf_cgroup_count(void)
 	register int c = 0;
 	struct bpf_perf_event_value val, delta, *prev_val, *cgrp_val;
 	__u32 cpu = bpf_get_smp_processor_id();
+	__u32 base = cpu * num_events;
 	__u32 cgrp_idx[BPERF_CGROUP__MAX_LEVELS];
 	int cgrp_cnt;
 	__u32 key, cgrp;
@@ -167,8 +170,8 @@ static int bperf_cgroup_count(void)
 		if (!prev_val)
 			continue;
 
-		// read from global perf_event array
-		key = idx * num_cpus + cpu;
+		/* read from global perf_event array */
+		key = base + idx;
 		err = bpf_perf_event_read_value(&events, key, &val, sizeof(val));
 		if (err)
 			continue;
-- 
2.56.1.987.g2ec0ab4260-goog


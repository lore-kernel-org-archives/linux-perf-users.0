Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407630;
	b=Ya+SpZD0awn2U7VwGjZUJGBJEaVbQkesbgqTn1IvckWxnXfON6BbgVs8zaQAz+8g7Lzb
	 fq/ifQMRAJY0oPBdj7vHt6tB08eb8aMM1T2i1Sdv0iDp6Qr2VE1+iZJ04aGxxHQlzLBat
	 bxoj0d0u2sOHdW1XPANum8KgVPF/KTVoYG07rSytzs4h/5ou86Lf6bH4nchnuzwSaXtdN
	 xryWaMF8ajmGSDoR98Ag40LF9RCqsFNX7+52tBOZ80iPTuBR1QaLh9uwnapAExvLDaiut
	 vdfPLWlEoaBj6XpWxPxfdlSrS6gq72r/7ao+xQfn2SEPrKihCKCFs2rPZPmnSndOXHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+8zwApAEqfFweZOdfTTHuGZjniARwcLX/5JZsyi9Rfo=;
	b=pPU/M6pNye+iPOY99CsxH0tLvbdqncceVweMHtzW0AeOjqYVJIfOOXj1nkxxhG1P5oTg
	 AUA1+H70JnK6oBO3uWmFub7qkBddodXMdZD6pnKZUzUhgwFNIs+9ydj+iQeM/vcqz1vJy
	 3Xei/AJOi9UUFDgCa7JZoU3nUjXDFmcU6lPw7QZMbFeIWfRBOwRHChBA0CYiOsNiaHuWK
	 ow8y7CNnBe3BBVIHfKUKW82aq0CkmWadqhDssHe8UyazWkm9zsk/9oXNCljPf568ekKau
	 sCB3HD+3/ZOVkHmGrctxPr3corBsYY7J6mDD6u5QmUXtpQkB4iq0TWEgQaRazsoaQBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cuUcfAIr;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A3B606A32E
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A3B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cuUcfAIr
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869accaac2so1080855eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407629; x=1798012429; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8zwApAEqfFweZOdfTTHuGZjniARwcLX/5JZsyi9Rfo=;
        b=cuUcfAIrXMW2De0ZSvyc4DKnrAXvPf24Fp0g8UU+SVDkHwyo02HGQX5GPkssvIyAwS
         I/B812+xx6pd2OIuP4Q9r/skoYETwKp/ar06EVAv/YMrgfSGwQueeTgmW+o8pgS9n/ma
         WQ21ulZ6KoB5pXzTHSPE+N5TGuqTeRziwku7BXowz5/yGmdAU/DTnnKt69SqDTweoRBC
         eo5Z71OE7f8xTM7T+7RCwCENliB2vH80DIXeQg9qHDoKHYPJesCUei0/mvKcfTUAPCBR
         2yJm+rWdVMhf8cfV40VHL15m7US03a9dz43PHgYkslBnMCr135BWekLJmIF8QNETyHZH
         e2yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407629; x=1798012429;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8zwApAEqfFweZOdfTTHuGZjniARwcLX/5JZsyi9Rfo=;
        b=QbaLm5n9W6xNYlgrZWF+FGwUVeGycaNcWiwvoP3RtB4KvS93OXdc352olkHiRqY/hQ
         fLQG8ZtXJKBl0gOcbntuO2ZK+tDBbYGsbPkZPJh/Y6isYeB4QiYHDG5VUpu2lg6V78Os
         GSpFZ7sgVK0pko47YKq7Ui55tG8DPEjW75R7iWYQ2Y3irKRd+qjWU4fU3LfieTdXyJBT
         uGmC87F+Pr89TgQR4ICq0IHW8ZwZIrPcmU10jbXkpSDDo8aCkyT9hfrVjB7WXNgArztq
         Avlwflxgtr8P2oAa4VXYxxJ/uZMnxkSqw3hOX7hyq+2SbtQTdZjugymvFtO2LvQAB65n
         MLMA==
X-Forwarded-Encrypted: i=1; AL+hErEoGsi208i6iRPnE3gfUJH0cKM1VJRLf2W80yruEyhS/P4tBzyaUPuKZBtJxrw+Tz4TCkkhsFFpNUEm4Fk/OBGN@vger.kernel.org
X-Gm-Message-State: AB4q+uEONw2nDulgAhUNMaAf799z0UrqUOU59uHEIyWIJyk7wsHm/+nA
	nnh2gKpCVZdXdzTv9UdoiGPSk8qYMydsfb7RfVrgAOYS8LxD7vwN8FSNRfiHBzYLuAUqAI7kv1C
	U0yumABVnVw==
X-Received: from dydxu9-n1.prod.google.com ([2002:a05:693c:8949:10b0:386:ca3f:244f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:fb8c:b0:36a:79cd:12df
 with SMTP id 5a478bee46e88-38a57b0e2f1mr1898436eec.9.1797407628660; Tue, 15
 Dec 2026 23:53:48 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:36 -0800
In-Reply-To: <20261216075243.1039370-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216075243.1039370-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216075243.1039370-3-irogers@google.com>
Subject: [PATCH v3 2/9] perf stat bperf cgroup: Transpose events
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
2.98.0.rc1.278.g4ba0cf19fe-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227686;
	b=lR33GE8MvXMG+g0/uqLtMyaeEpDPbkxEH9aZ1pvZwbSKPUYi+MpuDj9g/sASjVv7eajd
	 ovh0T891VURFjC19Ie12LbInotmuQ6oFcXsbVocoy9hl8vx4VVK1Bhz/ksM/44TgskO47
	 4MU/xMgP7hTO+ir1Z4jtW2LyX5y/PitSbbcDfoDP5djcF6PoHvOhkMeBw8z7ycdJs9wDd
	 Wb4mgBxDE6TsQWE6d34Ydc+M4Cmv/NSFjpbib1yHeFprBhy9qoPgFFXJibyW1NVpDGzNX
	 15hpRYv2IY7utlJo/af8Tv93pWxeXmN6bONoM4gxsnsPIg18mmt6i15Z3WvOsQD7l5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
	b=XJD4CoFdQxwQsFQEy0E1k1Mw8PDOd8eRkFB1Zvfcy6nikRZkzdEwvlIl1jSDx+2QNCIC
	 tQF9dT05V/+IQ+CbaKdSGJYg7GnLLyKPz0WE8QtJUyXYwSNwwGHF9Pviw3Xyrclsc/K00
	 iRnHFmhdgIxPtUygu6NvKID7DOv5DkJOcThu0o8L175AXZHWZPKAN4Sp8bqIXcU0sFT1H
	 JZ/qAaFhpx6YEKr8YKrUPmlbsjFHSVgMP/UZNSvrOcqNRuMM2ngFqXDnNlrOaoaiN1cko
	 0YyqxfZI74XQbEggreL3B0Ku+CA0AbHk3zKYN4GBLBHcuABjyHhf36EHRpjr2bT3N9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pzljzC0M;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8629606A334
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 05:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8629606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pzljzC0M
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387568f8f14so3767231eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797227685; x=1797832485; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
        b=pzljzC0Mo3SNVA6Ih99PkeLc3a5FxviwFFBmSj4FeWW4AfnTHtlKS9mk8QoiZVCcx9
         8cgGUbPWWF6aYTA2H/Amz4jbDtJU2Zi36CDHylbEg5C7GTBv++L+rgLDGn0aEePiONd8
         xOj1XVx09Mg72kRc5DjLMg2PhVZzbmrbxZDFtqpVRa+GTjv+WgGmhaJxQqNqiiXzysGs
         FbCiu7vbEEGt/gR14fCPJ8ul1fDsNEFT5VXo0B/8PB9DEUYzUQ3/7syOe0RsZmDeakS2
         2tUCjvyNflqyolT+tXuBUDzbMTuyoomT27gsSxS8TEBxEPkPivlDDECby5j3lTq+smas
         npDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227685; x=1797832485;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
        b=gBmsB3tSG+uSDSaAAjIkiuloy2j5zJDjTjfIh9W6eiS8+f1OGnG2gr+jWzWsPODVd9
         2gg4LphUwAqp/DFs31mDq3AuEeXGJt3opKZdiFdGW1IDKhasaPK0o4dljQt7gKfuuFEf
         ECL10KjH9FTcG7Cxv6siheyvNi8Z7tsEIfowKVYIZr12GLIuX1mblWrcgjHU4lBsNAnO
         JWTqekmAw1Z7Xdm3tOjQz3iXHf04eRIIbii+zGxmTX7eS5TNiwtuKZxy7Z3AQVy9qVqw
         Ltmj1uxe9CL3rDdVxJKv6MEimnvXxgb5Q9h+ojvfHbBqzgPhbAagsm/sizz1cwloqrkq
         ME1w==
X-Forwarded-Encrypted: i=1; AL+hErF7xJq7zGB9VqQ0wuMniXqCR+aOKAnvA/qOjWZYFtEKauSR+0rrExhUYYaCN5GYysx7061wO5NcRCeDbdFnFyPO@vger.kernel.org
X-Gm-Message-State: AB4q+uHRVWuDcIGdKgivqp+Khyh8JuW4iaw4EwnOU0wzPH2wazVfODLB
	f/mrQ8fiY0ozrR17caWpFgBSB6uyVLPlT1ZYQN8xpEFdrcCOjw+QAieUhh3VgxJ39GCdZnLFPAp
	3bCgMAXxejw==
X-Received: from dybpn10.prod.google.com ([2002:a05:7301:438a:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3b1a:b0:386:b494:8642
 with SMTP id 5a478bee46e88-389fc90a273mr6125374eec.13.1797227684708; Sun, 13
 Dec 2026 21:54:44 -0800 (PST)
Date: Sun, 13 Dec 2026 21:54:24 -0800
In-Reply-To: <20261214055428.1575757-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214055428.1575757-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214055428.1575757-3-irogers@google.com>
Subject: [PATCH v1 2/6] perf stat bperf cgroup: Transpose events
 perf_event_array to per-CPU contiguous layout
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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


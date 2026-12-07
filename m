Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618163;
	b=XSH3zXaGdx5eKLZGXScBWuJsVngpznijxfGFIDdXN8aLd+a3SVvn6zCTgRoK2LdS29NU
	 lOkuk3AH+vzVR+lZHj5H+RRLg4PDxMWm+g7nCDF44DsSU/zrQ5Nd9u0F5nAzcgnG2Arn3
	 OBYNqkMJAzGc+BmM4+98n9QVKOSTFqmGC02VWs5J4sm86I17LDMAtypbiehZl10dcvbAE
	 9H//E7HQyAQjXoGGzzOvwZCOYPJB5MIaYSIS+8xMSOWhRh++6vYnqI6MLDuDjtbqfrJDo
	 Cru/VdhJOZOYDPXPhxTxmsLWApXAd6Ah+Q8d2Vl9Ngaobi5VnBYSrtpQnvOJWDjvulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=y6+6x7c+nAoeaf6ldCzfyU8uRC+KkG2W7LadOFmD+MU=;
	b=yH0Ae5RrbFvWSB1CIxa2nLay0W8tSASDjJnQNeWLctnRUtsq7NGA+fr6vpiz44VgEIUD
	 7t4OpOcAFuFgROiRhfF1fGRmf05aANvuZHIzB1D3wA7IL/cAUMXW/WDz2tLt3OCgW8a2q
	 O8QYZ9TvtSsai58ncMjQe3OT01AM8FCGIUoyurtqivoXr32n8r3jQTRrtq0i807tFvT0o
	 AivRj9nCC7B2hX1BC9qFS6HTlDQgX5XN3nwlO6vsDUNe2sndItq2yEjr8sP7WCaMl5bH1
	 qgyt8d1Vem24ugdqsZfHZXEjCfDba5eikktdItFM7wysRwSNZW2k7zSlAjLOqjrcxtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="IHG/Xiur";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AD8606A338
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AD8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IHG/Xiur
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386df943355so3327435eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618162; x=1797222962; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6+6x7c+nAoeaf6ldCzfyU8uRC+KkG2W7LadOFmD+MU=;
        b=IHG/XiurV81a0JfKYsJzx5+dwEZEAxWiZ3j/5rTF5GgIJ+hj6TSrxKi+dGrrXVidY/
         KEqIzEm5CTe5TF0JMtGlXoBpb9GUu1QHcA+sliNCF69rcnOaXRdRaUHrMcHSh3X2HirI
         oUcuMu5WM2YVUz9JpY9Vv9XJKRFRiJYNnw6ajJG0rioQeNHmkvDCHj/wYJufoW1cRh3c
         2iw2DbMOv0aLBn3gRk6mqpgEptLuqyeXJ7RThvtNcRaaGF1kY7LuYT+Py4EtnkSx6RhR
         V0oa1yLeDlvQ2m11xygp62qbpkHWGJuTCQNSrWXsBSTe64wLWVVPN8NJtm+p6tt81Vbl
         drsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618162; x=1797222962;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6+6x7c+nAoeaf6ldCzfyU8uRC+KkG2W7LadOFmD+MU=;
        b=qokziuKLER16Ih3lGNxX9GAu8ah9rrW6yvkwTg5AXfDLeadsDKfLYSWnk8rB164dWh
         rh4pY/Bnl6iT6LsLj20QMc5wLPXJR6x8kCiOPzl41CStwOg3I5hCRXLfiDTuGg5/bH7s
         Z+NIfVjRveie5Y2Fq+zgYyrGZvytsinHpPh6tRtGPho0Rtzb5U7AnH6CTrLmUi9XpZcV
         JsT9WpGsZFhJfSMte0hBK9n2ux3x+1yna0I68bgkV7jU2RijFqGH/evOEW/Ktw58MCZG
         k++OoBHhdTGG1yaW9kEvnCMrKw4YkOuE/yCi8KuHdBhb+MMPGcxjitOIQHg+X4dFCRdC
         7NHQ==
X-Gm-Message-State: APuU4Z9iewHvK8xOoxt5zZrkI1YsVmyB67haVbR+UI56I5mDtr2RScrg
	oxWl7C6/8b4IclMSBOyDoUAUTJGw4/JF39fllh8dLMX/mfNcSAt3SNq7nnIMqeO+vI9lP5novtL
	Lq7aQjZhwxA==
X-Received: from dlgo33-n2.prod.google.com ([2002:a05:7022:b1e1:20b0:1b5:cfa0:47ca])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:3f02:b0:1b5:b09c:c575
 with SMTP id a92af1059eb24-1b5d70e8cd3mr9410549c88.10.1796618161815; Sun, 06
 Dec 2026 20:36:01 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:26 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-9-irogers@google.com>
Subject: [PATCH v4 08/16] perf pmu: Probe event group size limits
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Extend perf_pmu__probe() with check_group_active() and
probe_group_limits() to determine the maximum number of events in a
group that are counted simultaneously, without multiplexing
(max_group_size). After each event is added to the group, the group is
enabled and checked to be counting by comparing time_running with
time_enabled.

The number of events in a group accepted by perf_event_open() isn't
reported as it doesn't reflect what can be counted: disabled events are
accepted so that groups may be scheduled by hand and many PMUs accept
groups of enabled events that can never be scheduled.

On core PMUs, where cycles and instructions may use dedicated fixed
counters, also probe a group of general-purpose (GP) hardware events to
determine max_gp_group_size.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 315 +++++++++++++++++++++++++++++++++++++++++-
 tools/perf/util/pmu.h |  14 ++
 2 files changed, 328 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index ebeeb36a4cd4..872c44ebe211 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -3234,6 +3234,219 @@ static bool try_open_attr_variants(struct perf_event_attr *attr,
 	return false;
 }
 
+/*
+ * Enable @leader_fd's group briefly and verify that both the group leader and
+ * @last_fd run for 100% of their enabled time without multiplexing.
+ */
+static bool check_group_active(int leader_fd, int last_fd)
+{
+	u64 before[3] = { 0, 0, 0 };
+	u64 after[3] = { 0, 0, 0 };
+	u64 f_before[3] = { 0, 0, 0 };
+	u64 f_after[3] = { 0, 0, 0 };
+	u64 delta_ena, delta_run;
+	bool check_follower = false;
+
+	if (read(leader_fd, before, sizeof(before)) != sizeof(before))
+		return false;
+
+	if (last_fd >= 0 && read(last_fd, f_before, sizeof(f_before)) == sizeof(f_before))
+		check_follower = true;
+
+	if (ioctl(leader_fd, PERF_EVENT_IOC_ENABLE, PERF_IOC_FLAG_GROUP) < 0)
+		return false;
+
+	for (int spin = 0; spin < 20000; spin++)
+		barrier();
+
+	ioctl(leader_fd, PERF_EVENT_IOC_DISABLE, PERF_IOC_FLAG_GROUP);
+
+	if (read(leader_fd, after, sizeof(after)) != sizeof(after))
+		return false;
+
+	if (check_follower && read(last_fd, f_after, sizeof(f_after)) != sizeof(f_after))
+		return false;
+
+	delta_ena = after[1] - before[1];
+	delta_run = after[2] - before[2];
+	if (delta_ena == 0 || delta_run != delta_ena)
+		return false;
+
+	if (check_follower) {
+		u64 f_delta_ena = f_after[1] - f_before[1];
+		u64 f_delta_run = f_after[2] - f_before[2];
+
+		if (f_delta_ena == 0 || f_delta_run != f_delta_ena)
+			return false;
+	}
+
+	return true;
+}
+
+static int open_active_group_leader(struct perf_event_attr *leader_attr,
+				    pid_t *pid, int *cpu, unsigned long flags)
+{
+	int fd = sys_perf_event_open(leader_attr, *pid, *cpu, -1, flags);
+
+	if (fd < 0)
+		return -1;
+	if (check_group_active(fd, -1))
+		return fd;
+	close(fd);
+
+	/*
+	 * If the probe thread could not be pinned to *@cpu (e.g. due to cgroup
+	 * cpuset restrictions or pthread_create() failure), a (pid=0, cpu>=0)
+	 * event never runs during the local spin. Retry unpinned for this task
+	 * and then CPU-wide on *@cpu.
+	 */
+	if (*pid == 0 && *cpu >= 0) {
+		fd = sys_perf_event_open(leader_attr, 0, -1, -1, flags);
+		if (fd >= 0) {
+			if (check_group_active(fd, -1)) {
+				*cpu = -1;
+				return fd;
+			}
+			close(fd);
+		}
+		fd = sys_perf_event_open(leader_attr, -1, *cpu, -1, flags);
+		if (fd >= 0) {
+			if (check_group_active(fd, -1)) {
+				*pid = -1;
+				return fd;
+			}
+			close(fd);
+		}
+	}
+	return -1;
+}
+
+static int open_group_follower(const struct perf_event_attr *attr,
+			       u64 read_format, pid_t pid, int cpu,
+			       int leader_fd, unsigned long flags,
+			       enum rlimit_action *set_rlimit)
+{
+	struct perf_event_attr follower_attr = *attr;
+	int fd;
+
+	follower_attr.disabled = 0;
+	follower_attr.read_format = read_format;
+
+	fd = sys_perf_event_open(&follower_attr, pid, cpu, leader_fd, flags);
+	if (fd < 0 && errno == EMFILE && rlimit__increase_nofile(set_rlimit))
+		fd = sys_perf_event_open(&follower_attr, pid, cpu, leader_fd, flags);
+	if (fd < 0) {
+		/* The leader's times show whether the whole group is counting. */
+		follower_attr.read_format = 0;
+		fd = sys_perf_event_open(&follower_attr, pid, cpu, leader_fd, flags);
+	}
+	return fd;
+}
+
+/*
+ * Probe the maximum number of events in a group that are counted
+ * simultaneously, without multiplexing. Opening a group doesn't imply it can
+ * be scheduled, many PMUs accept groups of enabled events that can never be
+ * counted, so after each follower is added the group is enabled and checked
+ * to be running.
+ */
+static void probe_group_limits(const struct perf_event_attr *attrs, size_t nr_attrs,
+			       pid_t pid, int cpu, unsigned long flags,
+			       int *max_size, bool *capped)
+{
+	struct perf_event_attr leader_attr;
+	int leader_fd;
+	int fds[MAX_PROBE_GROUP_SIZE];
+	bool skip_wrap[MAX_PROBE_GROUP_SIZE] = {};
+	int nr_followers = 0;
+	size_t next_idx = 1;
+	bool wrapped = false;
+	enum rlimit_action set_rlimit = NO_CHANGE;
+
+	*max_size = 0;
+	*capped = false;
+
+	if (!attrs || nr_attrs == 0)
+		return;
+	if (nr_attrs > MAX_PROBE_GROUP_SIZE)
+		nr_attrs = MAX_PROBE_GROUP_SIZE;
+
+	leader_attr = attrs[0];
+	leader_attr.disabled = 1;
+	leader_attr.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING;
+
+	/* The times are needed to determine whether the group is counting. */
+	leader_fd = open_active_group_leader(&leader_attr, &pid, &cpu, flags);
+	if (leader_fd < 0)
+		return;
+	*max_size = 1;
+
+	for (int count = 2; count <= MAX_PROBE_GROUP_SIZE; count++) {
+		int fd = -1;
+
+		while (!wrapped && next_idx < nr_attrs) {
+			size_t cand = next_idx++;
+			int cand_fd;
+
+			cand_fd = open_group_follower(&attrs[cand],
+						      leader_attr.read_format,
+						      pid, cpu, leader_fd, flags,
+						      &set_rlimit);
+			if (cand_fd >= 0 && check_group_active(leader_fd, cand_fd)) {
+				fd = cand_fd;
+				break;
+			}
+			if (cand_fd >= 0)
+				close(cand_fd);
+			skip_wrap[cand] = true;
+		}
+
+		if (fd < 0) {
+			/*
+			 * When wrapping around to repeat events, skip
+			 * candidates that failed to schedule earlier (such as
+			 * fixed-counter-only ref-cycles or constrained events)
+			 * so remaining counters are still probed.
+			 */
+			if (!wrapped) {
+				wrapped = true;
+				next_idx = 0;
+			}
+			for (size_t tried = 0; tried < nr_attrs; tried++) {
+				size_t cand = (next_idx + tried) % nr_attrs;
+				int cand_fd;
+
+				if (skip_wrap[cand])
+					continue;
+				cand_fd = open_group_follower(&attrs[cand],
+							      leader_attr.read_format,
+							      pid, cpu, leader_fd, flags,
+							      &set_rlimit);
+				if (cand_fd >= 0 && check_group_active(leader_fd, cand_fd)) {
+					fd = cand_fd;
+					next_idx = (cand + 1) % nr_attrs;
+					break;
+				}
+				if (cand_fd >= 0)
+					close(cand_fd);
+				skip_wrap[cand] = true;
+			}
+			if (fd < 0)
+				break;
+		}
+
+		fds[nr_followers++] = fd;
+		*max_size = count;
+	}
+
+	if (*max_size >= MAX_PROBE_GROUP_SIZE)
+		*capped = true;
+
+	for (int i = 0; i < nr_followers; i++)
+		close(fds[i]);
+	close(leader_fd);
+}
+
 enum probe_exclude_flag {
 	PROBE_EXCLUDE_USER,
 	PROBE_EXCLUDE_KERNEL,
@@ -3613,15 +3826,20 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 			}
 		}
 	} else if (pmu->is_core) {
+		/*
+		 * List fixed-counter candidates (cycles, instructions,
+		 * ref-cycles) before GP-counter events so probe_group_limits()
+		 * includes all fixed counters before exhausting GP counters.
+		 */
 		static const char * const core_events[] = {
 			"cycles",
 			"instructions",
+			"ref-cycles",
 			"branches",
 			"branch-misses",
 			"cache-misses",
 			"cache-references",
 			"bus-cycles",
-			"ref-cycles",
 		};
 		char buf[256];
 
@@ -4146,6 +4364,101 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 		}
 	}
 
+	/* 6. Max number of events in a group counted simultaneously. */
+	if (pmu->name && (!strcmp(pmu->name, "kprobe") || !strcmp(pmu->name, "uprobe"))) {
+		if (pmu->probed.can_leader_sampling || pmu->probed.can_sw_grouping) {
+			pmu->probed.max_group_size = MAX_PROBE_GROUP_SIZE;
+			pmu->probed.max_group_capped = true;
+		} else {
+			pmu->probed.max_group_size = 1;
+		}
+	} else {
+		probe_group_limits(group_attrs, nr_group_attrs, pid, cpu, flags,
+				   &pmu->probed.max_group_size,
+				   &pmu->probed.max_group_capped);
+	}
+
+	/*
+	 * On core PMUs, cycles/instructions/ref-cycles (and bus-cycles on
+	 * modern Intel cores) may use fixed counters in addition to
+	 * general-purpose (GP) programmable counters. Probe a GP-only event
+	 * group rotating through distinct GP events to determine the GP limit.
+	 */
+	if (pmu->is_core) {
+		static const char * const gp_events[] = {
+			"branches",
+			"branch-misses",
+			"cache-misses",
+			"cache-references",
+			"stalled-cycles-frontend",
+			"stalled-cycles-backend",
+		};
+		static const int gp_configs[] = {
+			PERF_COUNT_HW_BRANCH_INSTRUCTIONS,
+			PERF_COUNT_HW_BRANCH_MISSES,
+			PERF_COUNT_HW_CACHE_MISSES,
+			PERF_COUNT_HW_CACHE_REFERENCES,
+			PERF_COUNT_HW_STALLED_CYCLES_FRONTEND,
+			PERF_COUNT_HW_STALLED_CYCLES_BACKEND,
+		};
+		struct perf_event_attr gp_attrs[MAX_PROBE_GROUP_SIZE];
+		size_t nr_gp_attrs = 0;
+		pid_t gp_pid = pid;
+		int gp_cpu = cpu;
+		int gp_err = 0;
+
+		for (size_t i = 0;
+		     i < ARRAY_SIZE(gp_events) && nr_gp_attrs < MAX_PROBE_GROUP_SIZE; i++) {
+			const struct perf_event_attr *tmpl =
+				nr_gp_attrs > 0 ? &gp_attrs[0] : &base_attr;
+			char gp_buf[256];
+			struct perf_event_attr gp_attr;
+			bool parsed;
+
+			snprintf(gp_buf, sizeof(gp_buf), "%s/%s/", pmu->name, gp_events[i]);
+			memset(&gp_attr, 0, sizeof(gp_attr));
+			parsed = parse_candidate_attr(gp_buf, &gp_attr);
+			if (!parsed) {
+				gp_attr.type = PERF_TYPE_HARDWARE;
+				gp_attr.size = sizeof(gp_attr);
+				gp_attr.config = gp_configs[i];
+				if (perf_pmus__host_supports_extended_type())
+					gp_attr.config |= (__u64)pmu->type << PERF_PMU_TYPE_SHIFT;
+			}
+			gp_attr.sample_period = tmpl->sample_period;
+			gp_attr.freq = tmpl->freq;
+			gp_attr.sample_type = tmpl->sample_type;
+			gp_attr.exclude_user = tmpl->exclude_user;
+			gp_attr.exclude_kernel = tmpl->exclude_kernel;
+			gp_attr.exclude_hv = tmpl->exclude_hv;
+			gp_attr.exclude_idle = tmpl->exclude_idle;
+			gp_attr.exclude_host = tmpl->exclude_host;
+			gp_attr.exclude_guest = tmpl->exclude_guest;
+			gp_attr.disabled = 1;
+
+			if (nr_gp_attrs == 0) {
+				if (try_open_attr_variants(&gp_attr, false, pmu_cpu,
+							   flags, &gp_pid, &gp_cpu,
+							   /*out_fd=*/NULL, &gp_err)) {
+					gp_attrs[nr_gp_attrs++] = gp_attr;
+				}
+			} else {
+				int fd = sys_perf_event_open(&gp_attr, gp_pid, gp_cpu, -1, flags);
+
+				if (fd >= 0) {
+					close(fd);
+					gp_attrs[nr_gp_attrs++] = gp_attr;
+				}
+			}
+		}
+
+		if (nr_gp_attrs > 0) {
+			probe_group_limits(gp_attrs, nr_gp_attrs, gp_pid, gp_cpu, flags,
+					   &pmu->probed.max_gp_group_size,
+					   &pmu->probed.max_gp_group_capped);
+		}
+	}
+
 	if (keepalive_fd >= 0)
 		close(keepalive_fd);
 	pmu->probed.checked = true;
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 2ecc85210d63..bbeb21b168bc 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -278,6 +278,10 @@ struct perf_pmu {
 		bool exclude_host;
 		/** @probed.exclude_guest: Supports perf_event_attr::exclude_guest. */
 		bool exclude_guest;
+		/** @probed.max_group_capped: Was max_group_size capped at probe limit? */
+		bool max_group_capped;
+		/** @probed.max_gp_group_capped: Was max_gp_group_size capped at probe limit? */
+		bool max_gp_group_capped;
 		/** @probed.probe_event: Name of the event used to probe the PMU. */
 		char *probe_event;
 		/** @probed.open_err: errno if open_supported is false. */
@@ -286,6 +290,16 @@ struct perf_pmu {
 		int max_precise;
 		/** @probed.precise_mask: Bitmask of supported precise_ip levels (1..3). */
 		unsigned int precise_mask;
+		/**
+		 * @probed.max_group_size: Max events in a group counted
+		 * simultaneously, without multiplexing.
+		 */
+		int max_group_size;
+		/**
+		 * @probed.max_gp_group_size: Max general-purpose counter events
+		 * in a group counted simultaneously, without multiplexing.
+		 */
+		int max_gp_group_size;
 		/**
 		 * @probed.sample_types: Bitmask of supported
 		 * enum perf_event_sample_format flags.
-- 
2.56.1.915.g69d5ec7298-goog


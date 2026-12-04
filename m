Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365675;
	b=wEuNxKqIw0ghBPQptaVJvSg9L3rACiqJnNfH6Q/AtaKBqY8lEsfrPZmjbj5WHIu2fszr
	 2D3b+3KNak1SaLtWwCsIlj0qvbQCaGesOG+XCMC6MFEF2poI36dz8ovGZe7CTCkOl4cTX
	 Ox2HdussfXy7KrsUT+YmtzS+0AKLo0pY9SNFbmBYynTouJEn3iA0qxyfPZr4EAzRAJw8g
	 WXjm14CbszlD5Vbs1S1/TNzYkbjhoLZTg4t00he6Dgr/y/Jeukk4Y5nytSvlqDHYbxtP6
	 RsXuWnSkV2Yjr3H6ahp4p8pVz7aCZjQtyfvRTvVsLESUkmlG5pRDcNlHYe1WKCvrZvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vWxd6/85WW1tc2ClMyF995IjJiUAwCN9s3gXVS168zo=;
	b=URIZaMfE/JQDeZH1esn3WIssQ0IkXcPbyJAeAIF2LjsGlpeJZlW64P3TJo6lPWJt1M3T
	 mE+Bg9UrdlF9zvjKlOD2elFblRr4/Qow/rQDYKhVIJ94mPegm81whfE7+SDjRyz1E2f/B
	 nx86cKsaVINbz0FY6/ZVODgETGHsE3M8CW/vz+azNJLtgMY48edzby5lgVes7xFLi0Y1k
	 RFPNfNSyC63PxyPjinN3ggHskZF61gWwr1KD+vzK9CzbblVfKJkomR7j2ZUXDYDtXP6em
	 OC4opHl3y83lGU5R2Ph/GKGdsEkYKA3zNj/PP5zzNh1c0hr2RONFhAegnY7qOAJTZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jz0xdZUs;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471A1606A681
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 06:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 471A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jz0xdZUs
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so1091559eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 22:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796365673; x=1796970473; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWxd6/85WW1tc2ClMyF995IjJiUAwCN9s3gXVS168zo=;
        b=jz0xdZUsBVcpHdlorSLQqttRyZO7Q7luefFqwUQWhMhv/jfG6iP5IrKwit0HtkRGvQ
         1T2heemUEapgtL0nAdNJUgiD5Vl5xj0DpiOBHDtitBpwO//jFZrkrXCmA90x5MYkZ8be
         3XHr9tLhCKY0HbmxgYJTo960FYp5cW7cojPfXsDU0DWApxfGlGZwwnROtPOuBUUrpjCe
         WVF4WyiQ0z5brHcGQwqmAOkZvXYCMGnesWGbXUDhavxjJfJES+XqLdu8LF4fHRUclSW6
         FVA1/nODa0iGpYIvGpWj1GCc8Uuf1Kq24c4DX9LP2v8qTJflDk/7l914iUqHm/xKSDRw
         6hEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365673; x=1796970473;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWxd6/85WW1tc2ClMyF995IjJiUAwCN9s3gXVS168zo=;
        b=g8CHT4i99/6eJkYwAANG/LLSXtLPI34v60AfYtA0Q6YMbkP5P2ua3BR5r+gRWCQcg1
         Dn2rdzXZUS6PYDuIQCcrEjr9QsYWZxpRsTShFvYr+9Hlb7VbSLcFLSIJO5/hmjJpfCUL
         vyWn3j9x7Ub6VN0Q1bzPi9aIX9nZkyAVilcrG8pAY0QkWiSQTZE583s9gA1DZc0r3goA
         cau1q4vOpkf8GQMUQEpoO9cUA1mHZx7bJhyBY9wnbr2FhpSS0HsNcy+2G4KzVN1qSKkO
         W59RQ/bygoiHkTYhc4cU7LKgbCsF8mBHg64Zh4q2KvLxZfV6Bfg81SqcWXxqEQG8hYrm
         bsjA==
X-Forwarded-Encrypted: i=1; AL+hErG7KsVcoZB+TDyt6L1IzATdoEeGHynx4uKTjLFDTai2iaqChigaWScjQh65fLckSGK5m0jATjvfwMj3Y5ZnLiwf@vger.kernel.org
X-Gm-Message-State: APuU4Z92nlpdPEC23x0MFy7+cMZ5WobifIObAywKhReF5Ratjvbpe+FL
	t3jcs/WdDhlVrMh16U6eHZB5RRtrPYKXNb2Yt/egE6MvZ9ZAlyF9W/DaXJggCdUtlntcb3KpE2q
	nH+s+ngESNw==
X-Received: from dybnj9.prod.google.com ([2002:a05:7300:d089:b0:386:33c7:a7de])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9f06:b0:387:3dd4:e79
 with SMTP id 5a478bee46e88-3875212fef3mr1674575eec.26.1796365672973; Thu, 03
 Dec 2026 22:27:52 -0800 (PST)
Date: Thu,  3 Dec 2026 22:27:47 -0800
In-Reply-To: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <ce06968fea9828aac7292481a82bb0d5f51573f4.1796365469.git.irogers@google.com>
Subject: [PATCH v6 2/2] perf test: Add filtered event enabled time tests to event-times
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Extend the "Event times" test suite (tools/perf/tests/event-times.c)
with subtests verifying that filtered-out events stay in
PERF_EVENT_STATE_ON and do not accrue bogus total_time_enabled:

- Task and CPU filtered event times: open a cpu-clock event targeting
  both the current thread and one CPU, verifying zero enabled/running
  time when enabled on a non-matching CPU (including the mmap userpage),
  matching enabled and running times on the target CPU, zero time
  accrued after migrating away, and matching times across fork()
  inheritance.
- Hybrid PMU filtered event times: on systems with multiple core PMUs
  (including >2 core types), iterate all core PMUs and verify per-task
  core PMU events accrue zero enabled time while running on CPUs
  belonging to any other core PMU.
- Multiplexed and group filtered event times: iterate core PMUs and
  verify flexible events and groups in PERF_EVENT_STATE_INACTIVE
  (including siblings promoted to group leader on leader close)
  transition back to PERF_EVENT_STATE_ON on context switch and accrue
  zero enabled time after migrating to a filtered-out CPU.
- Pinned-blocked and group rollback event times: iterate core PMUs and
  verify that enabling a disabled sibling while a pinned exclusive
  event keeps its group leader INACTIVE makes the sibling accrue
  enabled (but not running) time with the group, and that
  group_sched_in() rollback of a pinned group (sized to pass the PMU's
  group validation, then blocked by earlier pinned events) leaves the
  rolled-back siblings ON and a disabled tail sibling OFF, including
  after re-enabling the leader on a filtered-out CPU and detaching it.

Reuse struct affinity from tools/perf/util/affinity.{c,h}, hardening
affinity__setup() to retry on EINVAL for large kernel cpumasks, adding
affinity__has_cpu(), and returning an error status from affinity__set().

Signed-off-by: Ian Rogers <irogers@google.com>
---
v6: Address Sashiko review of v5:
    https://lore.kernel.org/all/sashiko-outbox-248480@kernel.org/
  - Mark the multiplexed/group and pinned-blocked subtests exclusive so
    they don't contend for counters with parallel tests.
  - Set needs_mlock for the suite, as the task and CPU subtest mmaps the
    event userpage.
  - Don't print the uninitialized rt_child when read_times() fails.
  - Preserve errno across zfree() in affinity__setup().
  - Reword the pinned group rollback description in the changelog.

v5:
  - Add the "Pinned-blocked and group rollback event times" subtest
    covering the cases found reviewing Peter Zijlstra's v5 draft.
  - Factor out pick_pmu_and_other_cpu() and open_core_pmu_event_opts().
  - Update the comment for INACTIVE groups now living on
    epc->flexible_active.
  - Tested on non-hybrid as well as hybrid PMU configurations. The task
    and CPU subtest only needs a software event and 2 CPUs, so it
    covers any machine; the multiplexed/group and pinned-blocked
    subtests use a task+CPU filter on a single core PMU when not
    hybrid. Against an unpatched kernel with a single (non-hybrid)
    4-counter core PMU, the task and CPU, multiplexed/group and
    pinned-blocked subtests fail (e.g. "filtered CPU 1:
    ena=45214232 run=0"), while all pass with patch 1 applied.

v3:
  - Try PERF_TYPE_HARDWARE with PERF_COUNT_HW_CPU_CYCLES first on
    non-hybrid systems (perf_pmus__num_core_pmus() <= 1) in
    open_core_pmu_event() before falling back to raw PMU configs, as
    spotted by Sashiko on v2:
    https://lore.kernel.org/linux-perf-users/c41f98313862f6545863598dcde871cfb80aba59.1795582691.git.irogers@google.com/
  - Loop over candidate configs in open_core_pmu_event() and iterate all
    core PMUs via perf_pmus__scan_core() in the hybrid and multiplexing
    subtests to support hybrid machines with >2 CPU types.
---
 tools/perf/tests/event-times.c | 855 ++++++++++++++++++++++++++++++++-
 tools/perf/util/affinity.c     | 102 ++--
 tools/perf/util/affinity.h     |   5 +-
 3 files changed, 927 insertions(+), 35 deletions(-)

diff --git a/tools/perf/tests/event-times.c b/tools/perf/tests/event-times.c
index 56dd37ca760e..bb61d3ca52b3 100644
--- a/tools/perf/tests/event-times.c
+++ b/tools/perf/tests/event-times.c
@@ -1,18 +1,31 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <linux/bitmap.h>
 #include <linux/compiler.h>
+#include <linux/perf_event.h>
 #include <linux/string.h>
 #include <errno.h>
 #include <inttypes.h>
+#include <stdlib.h>
 #include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
 #include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+#include <internal/lib.h>
 #include <perf/cpumap.h>
+#include "cloexec.h"
 #include "tests.h"
 #include "evlist.h"
 #include "evsel.h"
 #include "debug.h"
 #include "parse-events.h"
+#include "pmu.h"
+#include "pmus.h"
 #include "thread_map.h"
 #include "target.h"
+#include "util/affinity.h"
+#include "../perf-sys.h"
 
 static int attach__enable_on_exec(struct evlist *evlist)
 {
@@ -239,4 +252,844 @@ static int test__event_times(struct test_suite *test __maybe_unused, int subtest
 	return ret;
 }
 
-DEFINE_SUITE("Event times", event_times);
+static int find_two_allowed_cpus(const struct affinity *aff, int *cpu0, int *cpu1)
+{
+	unsigned long c0, c1;
+
+	c0 = find_first_bit(aff->orig_cpus, aff->cpu_set_bits);
+	if (c0 >= aff->cpu_set_bits)
+		return -1;
+
+	c1 = find_next_bit(aff->orig_cpus, aff->cpu_set_bits, c0 + 1);
+	if (c1 >= aff->cpu_set_bits)
+		return -1;
+
+	*cpu0 = (int)c0;
+	*cpu1 = (int)c1;
+	return 0;
+}
+
+static int first_allowed_pmu_cpu(const struct affinity *aff,
+				 const struct perf_pmu *pmu)
+{
+	struct perf_cpu cpu;
+	unsigned int idx;
+
+	if (!pmu || !pmu->cpus || perf_cpu_map__is_empty(pmu->cpus)) {
+		unsigned long c = find_first_bit(aff->orig_cpus, aff->cpu_set_bits);
+
+		return c < aff->cpu_set_bits ? (int)c : -1;
+	}
+
+	perf_cpu_map__for_each_cpu(cpu, idx, pmu->cpus) {
+		if (affinity__has_cpu(aff, cpu.cpu))
+			return cpu.cpu;
+	}
+	return -1;
+}
+
+static uint64_t mono_ns(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return (uint64_t)ts.tv_sec * 1000000000ULL + (uint64_t)ts.tv_nsec;
+}
+
+static void burn_user_ms(unsigned int ms)
+{
+	uint64_t end = mono_ns() + (uint64_t)ms * 1000000ULL;
+
+	while (mono_ns() < end) {
+		for (int i = 0; i < 10000; i++)
+			asm volatile("" : "+r"(i) :: "memory");
+	}
+}
+
+struct read_times {
+	uint64_t val;
+	uint64_t ena;
+	uint64_t run;
+};
+
+static int read_times(int fd, struct read_times *rt)
+{
+	return read(fd, rt, sizeof(*rt)) == (ssize_t)sizeof(*rt) ? 0 : -1;
+}
+
+static int open_core_pmu_event_opts(const struct perf_pmu *pmu, pid_t pid,
+				    int cpu, int group_fd, bool disabled,
+				    bool pinned, bool exclusive)
+{
+	struct {
+		__u32 type;
+		__u64 config;
+	} candidates[3];
+	unsigned long flags = perf_event_open_cloexec_flag();
+	int nr_candidates = 0;
+
+	if (perf_pmus__num_core_pmus() <= 1) {
+		candidates[nr_candidates].type = PERF_TYPE_HARDWARE;
+		candidates[nr_candidates].config = PERF_COUNT_HW_CPU_CYCLES;
+		nr_candidates++;
+	} else if (perf_pmus__supports_extended_type()) {
+		candidates[nr_candidates].type = PERF_TYPE_HARDWARE;
+		candidates[nr_candidates].config =
+			((__u64)pmu->type << PERF_PMU_TYPE_SHIFT) |
+			PERF_COUNT_HW_CPU_CYCLES;
+		nr_candidates++;
+	}
+	candidates[nr_candidates].type = pmu->type;
+	candidates[nr_candidates].config = 0x3c;
+	nr_candidates++;
+	candidates[nr_candidates].type = pmu->type;
+	candidates[nr_candidates].config = 0;
+	nr_candidates++;
+
+	for (int i = 0; i < nr_candidates; i++) {
+		struct perf_event_attr attr = {
+			.type = candidates[i].type,
+			.size = sizeof(attr),
+			.config = candidates[i].config,
+			.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED |
+				       PERF_FORMAT_TOTAL_TIME_RUNNING,
+			.disabled = disabled ? 1 : 0,
+			.pinned = pinned ? 1 : 0,
+			.exclusive = exclusive ? 1 : 0,
+			.exclude_kernel = 1,
+			.exclude_hv = 1,
+		};
+		int fd = sys_perf_event_open(&attr, pid, cpu, group_fd, flags);
+
+		if (fd >= 0)
+			return fd;
+	}
+	return -1;
+}
+
+static int open_core_pmu_event(const struct perf_pmu *pmu, pid_t pid, int cpu,
+			       int group_fd, bool disabled)
+{
+	return open_core_pmu_event_opts(pmu, pid, cpu, group_fd, disabled,
+					false, false);
+}
+
+/*
+ * Verify that an event opened on both a task and a specific CPU remains in
+ * PERF_EVENT_STATE_ON (accruing neither enabled nor running time) when enabled
+ * or scheduled on other CPUs, including across fork() inheritance.
+ */
+static int test__event_times_task_and_cpu(struct test_suite *test __maybe_unused,
+					  int subtest __maybe_unused)
+{
+	struct perf_event_attr attr = {
+		.type = PERF_TYPE_SOFTWARE,
+		.size = sizeof(attr),
+		.config = PERF_COUNT_SW_CPU_CLOCK,
+		.read_format = PERF_FORMAT_TOTAL_TIME_ENABLED |
+			       PERF_FORMAT_TOTAL_TIME_RUNNING,
+		.disabled = 1,
+		.inherit = 1,
+		.exclude_kernel = 1,
+		.exclude_hv = 1,
+	};
+	struct perf_event_mmap_page *up = MAP_FAILED;
+	struct read_times rt0, rt_before, rt_after, rt_child;
+	struct affinity aff = {};
+	int cpu0, cpu1, fd = -1, status = 0;
+	int ret = TEST_FAIL;
+	pid_t pid;
+
+	if (affinity__setup(&aff) < 0)
+		return TEST_SKIP;
+
+	if (find_two_allowed_cpus(&aff, &cpu0, &cpu1) < 0 ||
+	    affinity__set(&aff, cpu1) < 0) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+
+	fd = sys_perf_event_open(&attr, 0, cpu0, -1, perf_event_open_cloexec_flag());
+	if (fd < 0) {
+		ret = (errno == EACCES || errno == EPERM) ? TEST_SKIP : TEST_FAIL;
+		goto out;
+	}
+
+	up = mmap(NULL, page_size, PROT_READ, MAP_SHARED, fd, 0);
+
+	/* Enable while running on non-matching cpu1: must stay in ON state. */
+	if (ioctl(fd, PERF_EVENT_IOC_ENABLE, 0) < 0)
+		goto out;
+
+	burn_user_ms(25);
+	if (read_times(fd, &rt0) < 0)
+		goto out;
+	if (rt0.ena != 0 || rt0.run != 0) {
+		pr_debug("FAILED: filtered CPU %d: ena=%" PRIu64 " run=%" PRIu64 "\n",
+			 cpu1, rt0.ena, rt0.run);
+		goto out;
+	}
+	if (up != MAP_FAILED && (up->time_enabled != 0 || up->time_running != 0)) {
+		pr_debug("FAILED: userpage accrued time while ON: ena=%llu run=%llu\n",
+			 (unsigned long long)up->time_enabled,
+			 (unsigned long long)up->time_running);
+		goto out;
+	}
+
+	/* Run on matching cpu0: enabled and running time must match. */
+	if (affinity__set(&aff, cpu0) < 0)
+		goto out;
+	burn_user_ms(25);
+	if (read_times(fd, &rt0) < 0 || rt0.run == 0 || rt0.ena != rt0.run) {
+		pr_debug("FAILED: mismatch on matching CPU %d: ena=%" PRIu64 " run=%" PRIu64 "\n",
+			 cpu0, rt0.ena, rt0.run);
+		goto out;
+	}
+
+	/* Migrate back to cpu1: neither enabled nor running time may advance. */
+	if (affinity__set(&aff, cpu1) < 0 || read_times(fd, &rt_before) < 0)
+		goto out;
+	burn_user_ms(25);
+	if (read_times(fd, &rt_after) < 0)
+		goto out;
+	if (rt_after.ena != rt_before.ena || rt_after.run != rt_before.run ||
+	    rt_after.ena != rt_after.run) {
+		pr_debug("FAILED: CPU %d: %" PRIu64 "/%" PRIu64 " -> %" PRIu64 "/%" PRIu64 "\n",
+			 cpu1, rt_before.ena, rt_before.run, rt_after.ena, rt_after.run);
+		goto out;
+	}
+
+	/* Verify inherited child event also stays in ON state on cpu1. */
+	pid = fork();
+	if (pid < 0)
+		goto out;
+	if (pid == 0) {
+		if (affinity__set(&aff, cpu0) < 0)
+			_exit(1);
+		burn_user_ms(20);
+		if (affinity__set(&aff, cpu1) < 0)
+			_exit(1);
+		burn_user_ms(20);
+		_exit(0);
+	}
+	if (waitpid(pid, &status, 0) != pid || !WIFEXITED(status) || WEXITSTATUS(status) != 0)
+		goto out;
+
+	if (read_times(fd, &rt_child) < 0)
+		goto out;
+	if (rt_child.run <= rt_after.run || rt_child.ena != rt_child.run) {
+		pr_debug("FAILED: inherited task+CPU mismatch: ena=%" PRIu64 " run=%" PRIu64 "\n",
+			 rt_child.ena, rt_child.run);
+		goto out;
+	}
+
+	ret = TEST_OK;
+out:
+	if (up != MAP_FAILED)
+		munmap(up, page_size);
+	if (fd >= 0)
+		close(fd);
+	affinity__cleanup(&aff);
+	return ret;
+}
+
+/*
+ * On hybrid / heterogeneous systems (>1 core PMU, including >2 CPU types),
+ * iterate all core PMUs and verify per-task events on each core PMU do not
+ * accrue enabled time while the task executes on CPUs belonging to any other
+ * core PMU.
+ */
+static int test__event_times_hybrid(struct test_suite *test __maybe_unused,
+				    int subtest __maybe_unused)
+{
+	struct hybrid_pmu_entry {
+		const struct perf_pmu *pmu;
+		int cpu;
+		int fd;
+	} *entries = NULL;
+	struct read_times *before = NULL, *after = NULL;
+	struct perf_pmu *pmu = NULL;
+	struct affinity aff = {};
+	int max_pmus = perf_pmus__num_core_pmus();
+	int nr_pmus = 0, checked_pairs = 0;
+	int ret = TEST_FAIL;
+
+	if (max_pmus <= 1)
+		return TEST_SKIP;
+
+	if (affinity__setup(&aff) < 0)
+		return TEST_SKIP;
+
+	entries = calloc(max_pmus, sizeof(*entries));
+	if (entries) {
+		for (int i = 0; i < max_pmus; i++)
+			entries[i].fd = -1;
+	}
+	before = calloc(max_pmus, sizeof(*before));
+	after = calloc(max_pmus, sizeof(*after));
+	if (!entries || !before || !after)
+		goto out;
+
+	while ((pmu = perf_pmus__scan_core(pmu)) != NULL && nr_pmus < max_pmus) {
+		int c;
+
+		if (!pmu->cpus || perf_cpu_map__is_empty(pmu->cpus))
+			continue;
+		c = first_allowed_pmu_cpu(&aff, pmu);
+		if (c < 0)
+			continue;
+		entries[nr_pmus].pmu = pmu;
+		entries[nr_pmus].cpu = c;
+		nr_pmus++;
+	}
+
+	if (nr_pmus < 2 || affinity__set(&aff, entries[0].cpu) < 0) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+
+	for (int i = 0; i < nr_pmus; i++) {
+		entries[i].fd = open_core_pmu_event(entries[i].pmu, 0, -1, -1, true);
+		if (entries[i].fd < 0) {
+			ret = TEST_SKIP;
+			goto out;
+		}
+	}
+
+	for (int i = 0; i < nr_pmus; i++) {
+		if (ioctl(entries[i].fd, PERF_EVENT_IOC_ENABLE, 0) < 0)
+			goto out;
+	}
+
+	for (int i = 0; i < nr_pmus; i++) {
+		struct perf_cpu pc = { .cpu = entries[i].cpu };
+
+		if (affinity__set(&aff, entries[i].cpu) < 0)
+			goto out;
+
+		for (int j = 0; j < nr_pmus; j++) {
+			if (read_times(entries[j].fd, &before[j]) < 0)
+				goto out;
+		}
+
+		if (i == 0) {
+			for (int j = 1; j < nr_pmus; j++) {
+				if (!perf_cpu_map__has(entries[j].pmu->cpus, pc) &&
+				    (before[j].ena != 0 || before[j].run != 0)) {
+					pr_debug("FAILED: %s accrued time before running\n",
+						 entries[j].pmu->name);
+					goto out;
+				}
+			}
+		}
+
+		burn_user_ms(25);
+
+		for (int j = 0; j < nr_pmus; j++) {
+			if (read_times(entries[j].fd, &after[j]) < 0)
+				goto out;
+		}
+
+		if (after[i].ena <= before[i].ena) {
+			pr_debug("FAILED: %s accrued 0 time on CPU %d\n",
+				 entries[i].pmu->name, entries[i].cpu);
+			goto out;
+		}
+
+		for (int j = 0; j < nr_pmus; j++) {
+			if (j == i || perf_cpu_map__has(entries[j].pmu->cpus, pc))
+				continue;
+			checked_pairs++;
+			if (after[j].ena != before[j].ena ||
+			    after[j].run != before[j].run) {
+				pr_debug("FAILED: on %s CPU %d, %s ena %" PRIu64 "->%" PRIu64 "\n",
+					 entries[i].pmu->name, entries[i].cpu,
+					 entries[j].pmu->name, before[j].ena, after[j].ena);
+				goto out;
+			}
+		}
+	}
+
+	ret = checked_pairs > 0 ? TEST_OK : TEST_SKIP;
+out:
+	if (entries) {
+		for (int i = 0; i < nr_pmus; i++) {
+			if (entries[i].fd >= 0)
+				close(entries[i].fd);
+		}
+		free(entries);
+	}
+	free(before);
+	free(after);
+	affinity__cleanup(&aff);
+	return ret;
+}
+
+static int pick_pmu_and_other_cpu(const struct perf_pmu *pmu,
+				  const struct affinity *aff,
+				  int *cpu0, int *cpu1, int *ev_cpu)
+{
+	unsigned long c;
+
+	*cpu0 = first_allowed_pmu_cpu(aff, pmu);
+	*cpu1 = -1;
+	if (*cpu0 < 0)
+		return -1;
+
+	if (perf_pmus__num_core_pmus() > 1 && pmu->cpus &&
+	    !perf_cpu_map__is_empty(pmu->cpus)) {
+		for_each_set_bit(c, aff->orig_cpus, aff->cpu_set_bits) {
+			struct perf_cpu pc = { .cpu = (int)c };
+
+			if (!perf_cpu_map__has(pmu->cpus, pc)) {
+				*cpu1 = (int)c;
+				break;
+			}
+		}
+		*ev_cpu = -1;
+	} else {
+		for_each_set_bit(c, aff->orig_cpus, aff->cpu_set_bits) {
+			if ((int)c != *cpu0) {
+				*cpu1 = (int)c;
+				break;
+			}
+		}
+		*ev_cpu = *cpu0;
+	}
+
+	return *cpu1 >= 0 ? 0 : -1;
+}
+
+static int test_one_pmu_mux_migration(const struct perf_pmu *pmu,
+				      struct affinity *aff)
+{
+	enum { NR_FLEX = 12, NR_CHECK = 14 };
+	struct read_times before[NR_CHECK], after[NR_CHECK];
+	int flex_fds[NR_FLEX];
+	int leader_fd = -1, sib_fd = -1, dis_sib_fd = -1;
+	int cpu0 = -1, cpu1 = -1, ev_cpu = -1;
+	int ret = TEST_FAIL;
+
+	for (int i = 0; i < NR_FLEX; i++)
+		flex_fds[i] = -1;
+
+	if (pick_pmu_and_other_cpu(pmu, aff, &cpu0, &cpu1, &ev_cpu) < 0 ||
+	    affinity__set(aff, cpu0) < 0)
+		return TEST_SKIP;
+
+	for (int i = 0; i < NR_FLEX; i++) {
+		flex_fds[i] = open_core_pmu_event(pmu, 0, ev_cpu, -1, false);
+		if (flex_fds[i] < 0) {
+			ret = TEST_SKIP;
+			goto out;
+		}
+	}
+
+	leader_fd = open_core_pmu_event(pmu, 0, ev_cpu, -1, false);
+	if (leader_fd < 0) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+	sib_fd = open_core_pmu_event(pmu, 0, ev_cpu, leader_fd, false);
+	dis_sib_fd = open_core_pmu_event(pmu, 0, ev_cpu, leader_fd, true);
+	if (sib_fd < 0 || dis_sib_fd < 0) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+
+	if (ioctl(dis_sib_fd, PERF_EVENT_IOC_ENABLE, 0) < 0)
+		goto out;
+
+	burn_user_ms(30);
+
+	/* Detach leader while group may be INACTIVE to exercise sibling promotion. */
+	close(leader_fd);
+	leader_fd = -1;
+	burn_user_ms(10);
+
+	if (affinity__set(aff, cpu1) < 0)
+		goto out;
+
+	for (int i = 0; i < NR_FLEX; i++) {
+		if (read_times(flex_fds[i], &before[i]) < 0)
+			goto out;
+	}
+	if (read_times(sib_fd, &before[NR_FLEX]) < 0 ||
+	    read_times(dis_sib_fd, &before[NR_FLEX + 1]) < 0)
+		goto out;
+
+	burn_user_ms(20);
+
+	for (int i = 0; i < NR_FLEX; i++) {
+		if (read_times(flex_fds[i], &after[i]) < 0)
+			goto out;
+	}
+	if (read_times(sib_fd, &after[NR_FLEX]) < 0 ||
+	    read_times(dis_sib_fd, &after[NR_FLEX + 1]) < 0)
+		goto out;
+
+	for (int i = 0; i < NR_CHECK; i++) {
+		if (before[i].ena == 0) {
+			pr_debug("FAILED: %s event %d accrued 0 enabled time on CPU %d\n",
+				 pmu->name, i, cpu0);
+			goto out;
+		}
+		if (after[i].ena != before[i].ena || after[i].run != before[i].run) {
+			pr_debug("FAILED: %s event %d CPU %d: %" PRIu64 " -> %" PRIu64 "\n",
+				 pmu->name, i, cpu1, before[i].ena, after[i].ena);
+			goto out;
+		}
+	}
+
+	ret = TEST_OK;
+out:
+	for (int i = 0; i < NR_FLEX; i++) {
+		if (flex_fds[i] >= 0)
+			close(flex_fds[i]);
+	}
+	if (leader_fd >= 0)
+		close(leader_fd);
+	if (sib_fd >= 0)
+		close(sib_fd);
+	if (dis_sib_fd >= 0)
+		close(dis_sib_fd);
+	return ret;
+}
+
+/*
+ * Verify that flexible events and groups in PERF_EVENT_STATE_INACTIVE (on
+ * epc->flexible_active), including promoted group siblings after leader
+ * close, transition back to PERF_EVENT_STATE_ON on sched_out and do not accrue
+ * enabled time after migrating to a filtered-out CPU across all core PMUs.
+ */
+static int test__event_times_mux_migration(struct test_suite *test __maybe_unused,
+					   int subtest __maybe_unused)
+{
+	struct perf_pmu *pmu = NULL;
+	struct affinity aff = {};
+	int tested = 0;
+	int ret = TEST_SKIP;
+
+	if (affinity__setup(&aff) < 0)
+		return TEST_SKIP;
+
+	while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
+		int err = test_one_pmu_mux_migration(pmu, &aff);
+
+		if (err == TEST_FAIL) {
+			ret = TEST_FAIL;
+			goto out;
+		}
+		if (err == TEST_OK)
+			tested++;
+	}
+
+	if (tested > 0)
+		ret = TEST_OK;
+out:
+	affinity__cleanup(&aff);
+	return ret;
+}
+
+static int test_one_pmu_pinned_blocked_and_rollback(const struct perf_pmu *pmu,
+						    struct affinity *aff)
+{
+	enum { NR_PIN_SIBS = 20, NR_BLOCKERS = 2 };
+	struct read_times rt, before_l, after_l, before_s, after_s;
+	int pin_fd = -1, flex_leader = -1, flex_dis_sib = -1;
+	int pin_leader = -1, pin_dis_sib = -1;
+	int pin_sibs[NR_PIN_SIBS], blockers[NR_BLOCKERS];
+	int cpu0 = -1, cpu1 = -1, ev_cpu = -1, nr_sibs = 0;
+	bool leader_error = false, rollback_checked = false;
+	int ret = TEST_FAIL;
+	ssize_t n;
+
+	for (int i = 0; i < NR_PIN_SIBS; i++)
+		pin_sibs[i] = -1;
+	for (int i = 0; i < NR_BLOCKERS; i++)
+		blockers[i] = -1;
+
+	if (pick_pmu_and_other_cpu(pmu, aff, &cpu0, &cpu1, &ev_cpu) < 0 ||
+	    affinity__set(aff, cpu0) < 0)
+		return TEST_SKIP;
+
+	/*
+	 * Part 1: Hold the PMU with a pinned exclusive event so a flexible
+	 * group stays in PERF_EVENT_STATE_INACTIVE, then enable a disabled
+	 * sibling and verify it matches the INACTIVE leader and stops accruing
+	 * enabled time after migrating to a filtered-out CPU.
+	 */
+	pin_fd = open_core_pmu_event_opts(pmu, 0, ev_cpu, -1, false, true, true);
+	if (pin_fd < 0) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+	burn_user_ms(10);
+	if (read_times(pin_fd, &rt) < 0 || rt.run == 0) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+
+	flex_leader = open_core_pmu_event(pmu, 0, ev_cpu, -1, false);
+	if (flex_leader < 0) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+	flex_dis_sib = open_core_pmu_event(pmu, 0, ev_cpu, flex_leader, true);
+	if (flex_dis_sib < 0) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+
+	burn_user_ms(15);
+	if (read_times(flex_leader, &before_l) < 0 ||
+	    read_times(flex_dis_sib, &before_s) < 0)
+		goto out;
+	if (before_l.ena == 0 || before_l.run != 0 ||
+	    before_s.ena != 0 || before_s.run != 0) {
+		pr_debug("FAILED: %s pre-enable: %" PRIu64 "/%" PRIu64 " %" PRIu64 "/%" PRIu64 "\n",
+			 pmu->name, before_l.ena, before_l.run,
+			 before_s.ena, before_s.run);
+		goto out;
+	}
+
+	if (ioctl(flex_dis_sib, PERF_EVENT_IOC_ENABLE, 0) < 0)
+		goto out;
+	burn_user_ms(20);
+	if (read_times(flex_dis_sib, &after_s) < 0)
+		goto out;
+	if (after_s.ena == 0 || after_s.run != 0) {
+		pr_debug("FAILED: %s INACTIVE sibling enable: ena=%" PRIu64 " run=%" PRIu64 "\n",
+			 pmu->name, after_s.ena, after_s.run);
+		goto out;
+	}
+
+	if (affinity__set(aff, cpu1) < 0 ||
+	    read_times(flex_leader, &before_l) < 0 ||
+	    read_times(flex_dis_sib, &before_s) < 0)
+		goto out;
+	burn_user_ms(20);
+	if (read_times(flex_leader, &after_l) < 0 ||
+	    read_times(flex_dis_sib, &after_s) < 0)
+		goto out;
+	if (after_l.ena != before_l.ena || after_l.run != before_l.run ||
+	    after_s.ena != before_s.ena || after_s.run != before_s.run) {
+		pr_debug("FAILED: %s pinned-blocked filtered CPU %d advanced\n",
+			 pmu->name, cpu1);
+		goto out;
+	}
+
+	close(flex_dis_sib);
+	flex_dis_sib = -1;
+	close(flex_leader);
+	flex_leader = -1;
+	close(pin_fd);
+	pin_fd = -1;
+
+	/*
+	 * Part 2: Trigger group_sched_in() rollback of a pinned group
+	 * (including a disabled tail sibling). Verify rolled-back siblings stay
+	 * ON (not INACTIVE) and the disabled sibling stays OFF after
+	 * re-enabling the leader on a filtered CPU and after detaching the
+	 * leader.
+	 *
+	 * PMUs validate group size at perf_event_open() time, so grow the
+	 * group until another sibling is rejected (or a cap is hit), keeping
+	 * room for the disabled tail sibling. Earlier pinned blocker events
+	 * hold counters so the group passes validation but cannot be
+	 * scheduled. Part 2 is optional: if it can't be set up, the Part 1
+	 * result stands.
+	 */
+	if (affinity__set(aff, cpu0) < 0)
+		goto out;
+
+	for (int i = 0; i < NR_BLOCKERS; i++) {
+		blockers[i] = open_core_pmu_event_opts(pmu, 0, ev_cpu, -1, false, true, false);
+		if (blockers[i] < 0)
+			goto done;
+	}
+	pin_leader = open_core_pmu_event_opts(pmu, 0, ev_cpu, -1, true, true, false);
+	if (pin_leader < 0)
+		goto done;
+	for (; nr_sibs < NR_PIN_SIBS; nr_sibs++) {
+		int fd = open_core_pmu_event(pmu, 0, ev_cpu, pin_leader, false);
+
+		if (fd < 0)
+			break;
+		pin_sibs[nr_sibs] = fd;
+	}
+	if (nr_sibs < NR_PIN_SIBS && nr_sibs > 0) {
+		/* Make room for the disabled tail sibling. */
+		nr_sibs--;
+		close(pin_sibs[nr_sibs]);
+		pin_sibs[nr_sibs] = -1;
+	}
+	if (nr_sibs == 0)
+		goto done;
+	pin_dis_sib = open_core_pmu_event(pmu, 0, ev_cpu, pin_leader, true);
+	if (pin_dis_sib < 0)
+		goto done;
+
+	if (ioctl(pin_leader, PERF_EVENT_IOC_ENABLE, 0) < 0)
+		goto out;
+	burn_user_ms(15);
+
+	/* read() returns 0 (EOF) for an event in PERF_EVENT_STATE_ERROR. */
+	n = read(pin_leader, &rt, sizeof(rt));
+	if (n == 0) {
+		leader_error = true;
+		rt.ena = rt.run = 0;
+	} else if (n != (ssize_t)sizeof(rt)) {
+		goto out;
+	}
+	if (leader_error || rt.run == 0) {
+		if (rt.ena != 0) {
+			pr_debug("FAILED: %s pinned ERROR leader accrued ena=%" PRIu64 "\n",
+				 pmu->name, rt.ena);
+			goto out;
+		}
+		for (int i = 0; i < nr_sibs; i++) {
+			if (read_times(pin_sibs[i], &rt) < 0)
+				goto out;
+			if (rt.ena != 0 || rt.run != 0) {
+				pr_debug("FAILED: %s rollback sib %d: %" PRIu64 "/%" PRIu64 "\n",
+					 pmu->name, i, rt.ena, rt.run);
+				goto out;
+			}
+		}
+		if (read_times(pin_dis_sib, &rt) < 0 || rt.ena != 0 || rt.run != 0) {
+			pr_debug("FAILED: %s rollback dis sib: ena=%" PRIu64 " run=%" PRIu64 "\n",
+				 pmu->name, rt.ena, rt.run);
+			goto out;
+		}
+
+		/*
+		 * Re-enable leader while filtered out on cpu1: moves leader
+		 * ERROR -> ON; siblings must remain ON/OFF and accrue 0 time.
+		 */
+		if (affinity__set(aff, cpu1) < 0 ||
+		    ioctl(pin_leader, PERF_EVENT_IOC_ENABLE, 0) < 0)
+			goto out;
+		burn_user_ms(20);
+
+		for (int i = 0; i < nr_sibs; i++) {
+			if (read_times(pin_sibs[i], &rt) < 0)
+				goto out;
+			if (rt.ena != 0 || rt.run != 0) {
+				pr_debug("FAILED: %s filtered CPU %d sib %d: ena=%" PRIu64 "\n",
+					 pmu->name, cpu1, i, rt.ena);
+				goto out;
+			}
+		}
+		if (read_times(pin_dis_sib, &rt) < 0 || rt.ena != 0 || rt.run != 0) {
+			pr_debug("FAILED: %s filtered CPU %d dis sib: ena=%" PRIu64 "\n",
+				 pmu->name, cpu1, rt.ena);
+			goto out;
+		}
+
+		/*
+		 * Detach leader on cpu1, then return to cpu0: disabled tail
+		 * sibling must still be OFF and accrue 0 enabled/running time.
+		 */
+		close(pin_leader);
+		pin_leader = -1;
+		burn_user_ms(15);
+		if (read_times(pin_sibs[0], &rt) < 0 || rt.ena != 0 || rt.run != 0) {
+			pr_debug("FAILED: %s promoted sib CPU %d: ena=%" PRIu64 "\n",
+				 pmu->name, cpu1, rt.ena);
+			goto out;
+		}
+
+		if (affinity__set(aff, cpu0) < 0)
+			goto out;
+		burn_user_ms(15);
+		if (read_times(pin_dis_sib, &rt) < 0 || rt.ena != 0 || rt.run != 0) {
+			pr_debug("FAILED: %s tail sib enabled: ena=%" PRIu64 " run=%" PRIu64 "\n",
+				 pmu->name, rt.ena, rt.run);
+			goto out;
+		}
+		rollback_checked = true;
+	}
+
+done:
+	if (!rollback_checked)
+		pr_debug("%s: pinned group rollback not triggered, checks skipped\n", pmu->name);
+	ret = TEST_OK;
+out:
+	if (flex_dis_sib >= 0)
+		close(flex_dis_sib);
+	if (flex_leader >= 0)
+		close(flex_leader);
+	if (pin_fd >= 0)
+		close(pin_fd);
+	if (pin_dis_sib >= 0)
+		close(pin_dis_sib);
+	for (int i = 0; i < NR_PIN_SIBS; i++) {
+		if (pin_sibs[i] >= 0)
+			close(pin_sibs[i]);
+	}
+	if (pin_leader >= 0)
+		close(pin_leader);
+	for (int i = 0; i < NR_BLOCKERS; i++) {
+		if (blockers[i] >= 0)
+			close(blockers[i]);
+	}
+	return ret;
+}
+
+/*
+ * Verify enabling a disabled sibling while its group leader is INACTIVE
+ * (blocked by a pinned exclusive event) and partial group_sched_in() rollback
+ * of an oversized pinned group across all core PMUs.
+ */
+static int test__event_times_pinned_rollback(struct test_suite *test __maybe_unused,
+					     int subtest __maybe_unused)
+{
+	struct perf_pmu *pmu = NULL;
+	struct affinity aff = {};
+	int tested = 0;
+	int ret = TEST_SKIP;
+
+	if (affinity__setup(&aff) < 0)
+		return TEST_SKIP;
+
+	while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
+		int err = test_one_pmu_pinned_blocked_and_rollback(pmu, &aff);
+
+		if (err == TEST_FAIL) {
+			ret = TEST_FAIL;
+			goto out;
+		}
+		if (err == TEST_OK)
+			tested++;
+	}
+
+	if (tested > 0)
+		ret = TEST_OK;
+out:
+	affinity__cleanup(&aff);
+	return ret;
+}
+
+static struct test_case tests__event_times[] = {
+	TEST_CASE("Basic event times", event_times),
+	TEST_CASE_REASON("Task and CPU filtered event times",
+			 event_times_task_and_cpu,
+			 "permissions or <2 allowed CPUs"),
+	TEST_CASE_REASON("Hybrid PMU filtered event times",
+			 event_times_hybrid,
+			 "not hybrid or permissions"),
+	TEST_CASE_REASON_EXCLUSIVE("Multiplexed and group filtered event times",
+				   event_times_mux_migration,
+				   "no hardware PMU or <2 allowed CPUs"),
+	TEST_CASE_REASON_EXCLUSIVE("Pinned-blocked and group rollback event times",
+				   event_times_pinned_rollback,
+				   "no hardware PMU or <2 allowed CPUs"),
+	{	.name = NULL, }
+};
+
+struct test_suite suite__event_times = {
+	.desc = "Event times",
+	.test_cases = tests__event_times,
+	.needs_mlock = true,
+};
diff --git a/tools/perf/util/affinity.c b/tools/perf/util/affinity.c
index 6c64b5f69a4e..86f672189119 100644
--- a/tools/perf/util/affinity.c
+++ b/tools/perf/util/affinity.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Manage affinity to optimize IPIs inside the kernel perf API. */
 #define _GNU_SOURCE 1
+#include <errno.h>
 #include <sched.h>
 #include <stdlib.h>
 #include <linux/bitmap.h>
@@ -10,73 +11,100 @@
 #include "cpumap.h"
 #include "affinity.h"
 
-static int get_cpu_set_size(void)
+static size_t get_cpu_set_bits(void)
 {
-	int sz = cpu__max_cpu().cpu + 8 - 1;
+	int max_cpu = cpu__max_cpu().cpu;
+	size_t bits = max_cpu > 0 ? (size_t)max_cpu : 0;
+
 	/*
 	 * sched_getaffinity doesn't like masks smaller than the kernel.
-	 * Hopefully that's big enough.
+	 * Start at >= 4096 bits, aligned to BITS_PER_LONG so bitmap_zalloc()
+	 * matches the exact byte size passed to sched_{get,set}affinity().
 	 */
-	if (sz < 4096)
-		sz = 4096;
-	return sz / 8;
+	if (bits < 4096)
+		bits = 4096;
+	return BITS_TO_LONGS(bits) * BITS_PER_LONG;
 }
 
 int affinity__setup(struct affinity *a)
 {
-	int cpu_set_size = get_cpu_set_size();
+	size_t bits = get_cpu_set_bits();
 
-	a->orig_cpus = bitmap_zalloc(cpu_set_size * 8);
-	if (!a->orig_cpus)
-		return -1;
-	sched_getaffinity(0, cpu_set_size, (cpu_set_t *)a->orig_cpus);
-	a->sched_cpus = bitmap_zalloc(cpu_set_size * 8);
+	*a = (struct affinity){};
+	for (;;) {
+		unsigned long *orig = bitmap_zalloc(bits);
+		int err;
+
+		if (!orig)
+			return -1;
+		if (sched_getaffinity(0, bits / 8, (cpu_set_t *)orig) == 0) {
+			a->orig_cpus = orig;
+			break;
+		}
+		err = errno;
+		zfree(&orig);
+		if (err != EINVAL || bits >= (1U << 20))
+			return -1;
+		bits <<= 1;
+	}
+
+	a->sched_cpus = bitmap_zalloc(bits);
 	if (!a->sched_cpus) {
 		zfree(&a->orig_cpus);
 		return -1;
 	}
-	bitmap_zero((unsigned long *)a->sched_cpus, cpu_set_size);
-	a->changed = false;
+	a->cpu_set_bits = bits;
 	return 0;
 }
 
+bool affinity__has_cpu(const struct affinity *a, int cpu)
+{
+	return a && a->orig_cpus && cpu >= 0 &&
+	       (size_t)cpu < a->cpu_set_bits && test_bit(cpu, a->orig_cpus);
+}
+
 /*
  * perf_event_open does an IPI internally to the target CPU.
  * It is more efficient to change perf's affinity to the target
  * CPU and then set up all events on that CPU, so we amortize
  * CPU communication.
  */
-void affinity__set(struct affinity *a, int cpu)
+int affinity__set(struct affinity *a, int cpu)
 {
-	int cpu_set_size = get_cpu_set_size();
+	int err;
 
 	/*
 	 * Return:
-	 * - if cpu is -1
+	 * - if cpu is < 0 (e.g. -1)
 	 * - restrict out of bound access to sched_cpus
 	 */
-	if (cpu == -1 || ((cpu >= (cpu_set_size * 8))))
-		return;
+	if (!a || !a->sched_cpus || cpu < 0 || (size_t)cpu >= a->cpu_set_bits)
+		return -1;
 
-	a->changed = true;
 	__set_bit(cpu, a->sched_cpus);
 	/*
-	 * We ignore errors because affinity is just an optimization.
-	 * This could happen for example with isolated CPUs or cpusets.
-	 * In this case the IPIs inside the kernel's perf API still work.
+	 * Callers such as evlist ignore errors because affinity is just an
+	 * optimization (for example with isolated CPUs or cpusets, where IPIs
+	 * inside the kernel's perf API still work), while tests may check the
+	 * return value.
 	 */
-	sched_setaffinity(0, cpu_set_size, (cpu_set_t *)a->sched_cpus);
+	err = sched_setaffinity(0, a->cpu_set_bits / 8, (cpu_set_t *)a->sched_cpus);
 	__clear_bit(cpu, a->sched_cpus);
+	if (err)
+		return -1;
+
+	a->changed = true;
+	return 0;
 }
 
 static void __affinity__cleanup(struct affinity *a)
 {
-	int cpu_set_size = get_cpu_set_size();
-
-	if (a->changed)
-		sched_setaffinity(0, cpu_set_size, (cpu_set_t *)a->orig_cpus);
+	if (a->changed && a->orig_cpus)
+		sched_setaffinity(0, a->cpu_set_bits / 8, (cpu_set_t *)a->orig_cpus);
 	zfree(&a->sched_cpus);
 	zfree(&a->orig_cpus);
+	a->cpu_set_bits = 0;
+	a->changed = false;
 }
 
 void affinity__cleanup(struct affinity *a)
@@ -87,17 +115,25 @@ void affinity__cleanup(struct affinity *a)
 
 void cpu_map__set_affinity(const struct perf_cpu_map *cpumap)
 {
-	int cpu_set_size = get_cpu_set_size();
-	unsigned long *cpuset = bitmap_zalloc(cpu_set_size * 8);
+	size_t bits = get_cpu_set_bits();
+	unsigned long *cpuset;
 	struct perf_cpu cpu;
 	unsigned int idx;
 
+	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpumap) {
+		if (cpu.cpu >= 0 && (size_t)cpu.cpu >= bits)
+			bits = BITS_TO_LONGS((size_t)cpu.cpu + 1) * BITS_PER_LONG;
+	}
+
+	cpuset = bitmap_zalloc(bits);
 	if (!cpuset)
 		return;
 
-	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpumap)
-		__set_bit(cpu.cpu, cpuset);
+	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpumap) {
+		if (cpu.cpu >= 0)
+			__set_bit(cpu.cpu, cpuset);
+	}
 
-	sched_setaffinity(0, cpu_set_size, (cpu_set_t *)cpuset);
+	sched_setaffinity(0, bits / 8, (cpu_set_t *)cpuset);
 	zfree(&cpuset);
 }
diff --git a/tools/perf/util/affinity.h b/tools/perf/util/affinity.h
index 7341194b2298..d21028e2465f 100644
--- a/tools/perf/util/affinity.h
+++ b/tools/perf/util/affinity.h
@@ -3,16 +3,19 @@
 #define PERF_AFFINITY_H 1
 
 #include <stdbool.h>
+#include <stddef.h>
 
 struct perf_cpu_map;
 struct affinity {
 	unsigned long *orig_cpus;
 	unsigned long *sched_cpus;
+	size_t cpu_set_bits;
 	bool changed;
 };
 
 void affinity__cleanup(struct affinity *a);
-void affinity__set(struct affinity *a, int cpu);
+bool affinity__has_cpu(const struct affinity *a, int cpu);
+int affinity__set(struct affinity *a, int cpu);
 int affinity__setup(struct affinity *a);
 void cpu_map__set_affinity(const struct perf_cpu_map *cpumap);
 
-- 
2.56.1.915.g69d5ec7298-goog


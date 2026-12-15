Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378525;
	b=Jbr26gxZlXWBAX3g+4UqeXRiENE9vBKsXaXIODsFIrIIOLzXLbWUSjxVEVk26HM7m5YB
	 QICzCEwfuNCt4BuuPpW9q8NoINsj5xBIcEBsBYmazjX0fUThNvocECjZFY3n3hiLiC16x
	 RHVffgg7OKudtf7pCIFrKoRlfZwv/2yg+4Q5ZmSn9TpqxvZqBEjmL9EtbRt/SuXmWLSPN
	 CNs+PCCnT2lkw8m1570V2B9hV+WPkXyi2nieagxWte3cy2kdTqxfiCEoGRRYnOvaP8xyZ
	 TMjNHbWlVPeYLW1CJdbM+4dxxK1pW/tgucZG+zqK5jKny+tik3HFEsII3U5etKMN1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ee6Im+K1Z9RnfXJ9zX5opQdIb1rOTRd9vX9R1HB/Ft4=;
	b=lNF3f0ShXHft3DxRThc3Q+isCjdRG0J66auL/bXK2IqFKMdq3a8PjzUSvfqyD/xgX1I7
	 Ev/aoRUKUoLdI5jHv5qdeJ0dAYt8WgqQ0h0JZyq4MyjkZNc998KzehUcauAN7xJWbfi7x
	 0XUvw+CMnNkZ0utIQPgZ/ZWjKylhSDRuhaHPzIWmlJZmFPzagKOThozNxl+2nwSr+F3t5
	 FPCtQs3hDwWSuXd3Qp2Bw329IFnCETGmMgzdOtT+FRu+0S2wuIKR1psutUu2kbh9slC5y
	 MKcSrOH9x52N9SLqIJts0J9sCUiqGa85qWgcVm+N+CqfU/KQlERNc5x684fch2ZeTKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G7M04Hkm;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DD3606A680
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DD3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G7M04Hkm
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso1844601eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 15:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378524; x=1797983324; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ee6Im+K1Z9RnfXJ9zX5opQdIb1rOTRd9vX9R1HB/Ft4=;
        b=G7M04HkmtBQZJwQ3IQItcoRL/aaiOcgSfyD9r8s49WoRspwR6iVKKnIyMjoyN65uDW
         OUwmFYxY71KPDg7ND7O/WMYccEvhzyGVY6bdQIc241SxsMnpjKM+X4JMhJFkNJbQ2JJZ
         bpW9MARjb2Duf1Lt52oE7LBq6lRQ+FQxMe6bVAOyNMK97CjehDvOQV7pPSfLjGuCUEuY
         ZlJ1HZ4k94bAuMyWSYqYge9eL+ppzf3BdEj0TsAczFNKLPdvuGWYIU737C7ny5df1FnR
         1naGXTMuEvK+EDGRNoa7xqjtCHshfjboXwvSL54uMkCFEJ9zSSDvlQSTiHUO90oQjPtD
         IpTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378524; x=1797983324;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ee6Im+K1Z9RnfXJ9zX5opQdIb1rOTRd9vX9R1HB/Ft4=;
        b=psqckK6XIVse+vCdKU/tFE/RgUxfkMaIAYDPNaSi0uumq+9vXzOoehuAzuL2Y3ENqW
         HeayQDTgTYXCLfZuTi5908leqq8JjmLU8Em8BKo3lKCzUI7I9XtCz7j5s1jpSsoVjwM8
         75W9q1zNL+ipRnz5QmEFPjlyMx6sLOkCrk1Ggm26BqZHK6EGMIpL0sZCZksuGqIiIbua
         +Eks/Tel50RCN+smvAK53ounQ/7Q07OoV7pHnG+E+RJb6IMItHdyHC8eG9qv6WoT1Ea3
         sVeHeizTnSHk/komJj5ieJeALwqtpNHV2FJjfOu7KgKC/kY5uGC2R8X9A2zq+DP3o6hf
         bjJA==
X-Forwarded-Encrypted: i=1; AL+hErGftbEWzfZzD21pJSf8DG9A+2MjRYzw14cpSWLvr876Yhm/AWGKscUDGaEL353NL6NuhBMdDXZVOVI0p+FwZNFq@vger.kernel.org
X-Gm-Message-State: AB4q+uFq00bR2bnsWXx/xYCX4rKKoqY9+DQNzBNfpte2GpLzO4adJad9
	VjkpwAFhi87HOuDatfPdj1UO4HPuYm0S2XpI+huXrCtaMKuWQBweW7eLPdddnEmY/UDDft9/W6E
	oWQa+VcRLoQ==
X-Received: from dycqw27-n1.prod.google.com ([2002:a05:7300:c01b:10b0:387:13e7:d0de])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f694:b0:38a:24a7:4340
 with SMTP id 5a478bee46e88-38a54446f1amr1396860eec.28.1797378523352; Tue, 15
 Dec 2026 15:48:43 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:19 -0800
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215234834.2625121-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215234834.2625121-3-irogers@google.com>
Subject: [PATCH v5 02/16] perf env: Make lazy perf_env initialization thread-safe
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Guard lazy initialization of kernel_is_64_bit, nr_cpus_avail, e_machine,
e_flags, cpuid, nr_pmu_mappings, pmu_mappings, and numa_map in
struct perf_env with env->lock, mark the double-checked fields _Atomic
using <stdatomic.h> acquire/release accesses, and use DO_ONCE() to
initialize the cached host utsname structure.

Make lazy initialization of env->cpuid (via perf_env__read_cpuid() and
perf_env__cpuid()) and (env->e_flags, env->e_machine) (via
perf_env__e_machine() and perf_session__e_machine(), where losing racers
adopt the winning cached value) write-once under env->lock so lockless
readers never observe freed strings or torn e_machine/e_flags pairs.
During single-threaded header processing, update env->cpuid and
(env->e_flags, env->e_machine) under env->lock in process_cpuid() and
process_e_machine() so pipe-mode HEADER_CPUID / HEADER_E_MACHINE records
still override any earlier host/arch fallback, and avoid caching
e_machine from print_pmu_caps(). Make perf_env__read_pmu_mappings()
static, publish pmu_mappings and nr_pmu_mappings together under
env->lock in process_pmu_mappings(), and avoid locking env->lock when
nothing is cached in perf_env__e_machine_nocache() or
perf_env__e_machine() with !env->arch.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/env.c     | 262 +++++++++++++++++++++++++-------------
 tools/perf/util/env.h     |  17 +--
 tools/perf/util/event.c   |   3 +-
 tools/perf/util/header.c  |  74 ++++++++---
 tools/perf/util/session.c |  37 +++++-
 5 files changed, 275 insertions(+), 118 deletions(-)

diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index ce1f9ab2c40a..6a474c89b9fd 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -261,7 +261,7 @@ void perf_env__exit(struct perf_env *env)
 	zfree(&env->arch);
 	zfree(&env->boot_id);
 	zfree(&env->cpu_desc);
-	zfree(&env->cpuid);
+	free(atomic_exchange_explicit(&env->cpuid, NULL, memory_order_relaxed));
 	zfree(&env->cmdline);
 	zfree(&env->cmdline_argv);
 	zfree(&env->sibling_dies);
@@ -312,41 +312,51 @@ void perf_env__init(struct perf_env *env)
 	env->bpf_progs.btfs = RB_ROOT;
 	init_rwsem(&env->bpf_progs.lock);
 #endif
-	env->kernel_is_64_bit = -1;
+	atomic_init(&env->kernel_is_64_bit, -1);
 	mutex_init(&env->lock);
 }
 
-static void perf_env__init_kernel_mode(struct perf_env *env)
+static const char *uts_machine(void)
 {
-	const char *arch = env->arch;
+	static struct utsname uts;
 
-	if (!arch) {
-		static struct utsname uts = { .machine[0] = '\0', };
+	DO_ONCE(uname, &uts);
+	return uts.machine[0] != '\0' ? uts.machine : NULL;
+}
 
-		if (uts.machine[0] == '\0')
-			uname(&uts);
-		if (uts.machine[0] != '\0')
-			arch = uts.machine;
-	}
+static void perf_env__init_kernel_mode(struct perf_env *env)
+{
+	const char *arch = env->arch ?: uts_machine();
+	int is_64_bit;
 
 	if (arch) {
 		if (strstr(arch, "64") || strstr(arch, "s390x"))
-			env->kernel_is_64_bit = 1;
+			is_64_bit = 1;
 		else
-			env->kernel_is_64_bit = 0;
-		return;
+			is_64_bit = 0;
+	} else {
+		/* Fallback if completely unresolvable (assume host-bitness) */
+		is_64_bit = (sizeof(void *) == 8) ? 1 : 0;
 	}
-
-	/* Fallback if completely unresolvable (assume host-bitness) */
-	env->kernel_is_64_bit = (sizeof(void *) == 8) ? 1 : 0;
+	atomic_store_explicit(&env->kernel_is_64_bit, is_64_bit, memory_order_release);
 }
 
 int perf_env__kernel_is_64_bit(struct perf_env *env)
 {
-	if (env->kernel_is_64_bit == -1)
+	int is_64_bit = atomic_load_explicit(&env->kernel_is_64_bit, memory_order_acquire);
+
+	if (is_64_bit != -1)
+		return is_64_bit;
+
+	mutex_lock(&env->lock);
+	is_64_bit = atomic_load_explicit(&env->kernel_is_64_bit, memory_order_relaxed);
+	if (is_64_bit == -1) {
 		perf_env__init_kernel_mode(env);
+		is_64_bit = atomic_load_explicit(&env->kernel_is_64_bit, memory_order_relaxed);
+	}
+	mutex_unlock(&env->lock);
 
-	return env->kernel_is_64_bit;
+	return is_64_bit;
 }
 
 bool perf_arch_is_big_endian(const char *arch)
@@ -531,7 +541,7 @@ int perf_env__read_cpu_topology_map(struct perf_env *env)
 	return 0;
 }
 
-int perf_env__read_pmu_mappings(struct perf_env *env)
+static int perf_env__read_pmu_mappings(struct perf_env *env)
 {
 	struct perf_pmu *pmu = NULL;
 	u32 pmu_num = 0;
@@ -544,7 +554,6 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
 		pr_debug("pmu mappings not available\n");
 		return -ENOENT;
 	}
-	env->nr_pmu_mappings = pmu_num;
 
 	if (strbuf_init(&sb, 128 * pmu_num) < 0)
 		return -ENOMEM;
@@ -558,6 +567,7 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
 	}
 
 	env->pmu_mappings = strbuf_detach(&sb, NULL);
+	env->nr_pmu_mappings = pmu_num;
 
 	return 0;
 
@@ -566,28 +576,52 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
 	return -1;
 }
 
-int perf_env__read_cpuid(struct perf_env *env)
+static int __perf_env__read_cpuid(struct perf_env *env)
 {
 	char cpuid[128];
+	char *dup;
 	struct perf_cpu cpu = {-1};
-	int err = get_cpuid(cpuid, sizeof(cpuid), cpu);
+	int err;
+
+	if (atomic_load_explicit(&env->cpuid, memory_order_relaxed))
+		return 0;
 
+	err = get_cpuid(cpuid, sizeof(cpuid), cpu);
 	if (err)
 		return err;
 
-	free(env->cpuid);
-	env->cpuid = strdup(cpuid);
-	if (env->cpuid == NULL)
+	dup = strdup(cpuid);
+	if (dup == NULL)
 		return ENOMEM;
+
+	atomic_store_explicit(&env->cpuid, dup, memory_order_release);
 	return 0;
 }
 
+int perf_env__read_cpuid(struct perf_env *env)
+{
+	int err;
+
+	if (atomic_load_explicit(&env->cpuid, memory_order_acquire))
+		return 0;
+
+	mutex_lock(&env->lock);
+	err = __perf_env__read_cpuid(env);
+	mutex_unlock(&env->lock);
+
+	return err;
+}
+
 static int perf_env__read_nr_cpus_avail(struct perf_env *env)
 {
-	if (env->nr_cpus_avail == 0)
-		env->nr_cpus_avail = cpu__max_present_cpu().cpu;
+	int nr_cpus = atomic_load_explicit(&env->nr_cpus_avail, memory_order_relaxed);
+
+	if (nr_cpus == 0) {
+		nr_cpus = cpu__max_present_cpu().cpu;
+		atomic_store_explicit(&env->nr_cpus_avail, nr_cpus, memory_order_release);
+	}
 
-	return env->nr_cpus_avail ? 0 : -ENOENT;
+	return nr_cpus ? 0 : -ENOENT;
 }
 
 static int __perf_env__read_core_pmu_caps(const struct perf_pmu *pmu,
@@ -702,7 +736,21 @@ int perf_env__read_core_pmu_caps(struct perf_env *env)
 
 int perf_env__nr_cpus_avail(struct perf_env *env)
 {
-	return env && !perf_env__read_nr_cpus_avail(env) ? env->nr_cpus_avail : 0;
+	int nr_cpus;
+
+	if (!env)
+		return 0;
+
+	nr_cpus = atomic_load_explicit(&env->nr_cpus_avail, memory_order_acquire);
+	if (nr_cpus)
+		return nr_cpus;
+
+	mutex_lock(&env->lock);
+	if (!perf_env__read_nr_cpus_avail(env))
+		nr_cpus = atomic_load_explicit(&env->nr_cpus_avail, memory_order_relaxed);
+	mutex_unlock(&env->lock);
+
+	return nr_cpus;
 }
 
 void cpu_cache_level__free(struct cpu_cache_level *cache)
@@ -861,17 +909,11 @@ uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
 
 	if (env) {
 		arch = env->arch;
-		is_64_bit = env->kernel_is_64_bit;
+		is_64_bit = atomic_load_explicit(&env->kernel_is_64_bit, memory_order_acquire);
 	}
 
-	if (!arch) {
-		static struct utsname uts = { .machine[0] = '\0', };
-
-		if (uts.machine[0] == '\0')
-			uname(&uts);
-		if (uts.machine[0] != '\0')
-			arch = uts.machine;
-	}
+	if (!arch)
+		arch = uts_machine();
 
 	e_machine = perf_arch_to_e_machine(arch, is_64_bit);
 
@@ -886,13 +928,16 @@ uint16_t perf_env__e_machine(struct perf_env *env, uint32_t *e_flags)
 	uint16_t e_machine;
 	uint32_t local_e_flags = 0;
 
-	if (env && env->e_machine != EM_NONE) {
-		if (e_flags)
-			*e_flags = env->e_flags;
+	if (!env)
+		return perf_env__e_machine_nocache(NULL, e_flags);
 
-		return env->e_machine;
+	e_machine = atomic_load_explicit(&env->e_machine, memory_order_acquire);
+	if (e_machine != EM_NONE) {
+		if (e_flags)
+			*e_flags = atomic_load_explicit(&env->e_flags, memory_order_relaxed);
+		return e_machine;
 	}
-	e_machine = perf_env__e_machine_nocache(env, &local_e_flags);
+
 	/*
 	 * Only cache the e_machine in perf_env if env->arch is not NULL.
 	 * If env->arch is NULL, the e_machine is just a fallback to EM_HOST.
@@ -900,10 +945,22 @@ uint16_t perf_env__e_machine(struct perf_env *env, uint32_t *e_flags)
 	 * thread-based session e_machine scanning later in
 	 * perf_session__e_machine().
 	 */
-	if (env && env->arch) {
-		env->e_machine = e_machine;
-		env->e_flags = local_e_flags;
+	if (!env->arch)
+		return perf_env__e_machine_nocache(env, e_flags);
+
+	mutex_lock(&env->lock);
+	e_machine = atomic_load_explicit(&env->e_machine, memory_order_relaxed);
+	if (e_machine != EM_NONE) {
+		if (e_flags)
+			*e_flags = atomic_load_explicit(&env->e_flags, memory_order_relaxed);
+		mutex_unlock(&env->lock);
+		return e_machine;
 	}
+	e_machine = perf_env__e_machine_nocache(env, &local_e_flags);
+	atomic_store_explicit(&env->e_flags, local_e_flags, memory_order_relaxed);
+	atomic_store_explicit(&env->e_machine, e_machine, memory_order_release);
+	mutex_unlock(&env->lock);
+
 	if (e_flags)
 		*e_flags = local_e_flags;
 
@@ -916,13 +973,11 @@ const char *perf_env__arch(struct perf_env *env)
 	const char *arch;
 
 	if (!env) {
-		static struct utsname uts = { .machine[0] = '\0', };
-		uint16_t host_e_machine;
+		const char *host_arch = uts_machine();
+
+		if (host_arch) {
+			uint16_t host_e_machine = perf_arch_to_e_machine(host_arch, -1);
 
-		if (uts.machine[0] == '\0')
-			uname(&uts);
-		if (uts.machine[0] != '\0') {
-			host_e_machine = perf_arch_to_e_machine(uts.machine, -1);
 			return e_machine_to_perf_arch(host_e_machine);
 		}
 		return e_machine_to_perf_arch(EM_HOST);
@@ -954,46 +1009,70 @@ const char *perf_env__arch_strerrno(uint16_t e_machine, int err)
 
 const char *perf_env__cpuid(struct perf_env *env)
 {
-	int status;
+	const char *cpuid = atomic_load_explicit(&env->cpuid, memory_order_acquire);
 
-	if (!env->cpuid) { /* Assume local operation */
-		status = perf_env__read_cpuid(env);
-		if (status)
+	if (cpuid)
+		return cpuid;
+
+	mutex_lock(&env->lock);
+	cpuid = atomic_load_explicit(&env->cpuid, memory_order_relaxed);
+	if (!cpuid) { /* Assume local operation */
+		if (__perf_env__read_cpuid(env)) {
+			mutex_unlock(&env->lock);
 			return NULL;
+		}
+		cpuid = atomic_load_explicit(&env->cpuid, memory_order_relaxed);
 	}
+	mutex_unlock(&env->lock);
 
-	return env->cpuid;
+	return cpuid;
 }
 
 int perf_env__nr_pmu_mappings(struct perf_env *env)
 {
-	int status;
+	int nr;
 
+	mutex_lock(&env->lock);
 	if (!env->nr_pmu_mappings) { /* Assume local operation */
-		status = perf_env__read_pmu_mappings(env);
-		if (status)
+		if (perf_env__read_pmu_mappings(env)) {
+			mutex_unlock(&env->lock);
 			return 0;
+		}
 	}
+	nr = env->nr_pmu_mappings;
+	mutex_unlock(&env->lock);
 
-	return env->nr_pmu_mappings;
+	return nr;
 }
 
 const char *perf_env__pmu_mappings(struct perf_env *env)
 {
-	int status;
+	const char *mappings;
 
+	mutex_lock(&env->lock);
 	if (!env->pmu_mappings) { /* Assume local operation */
-		status = perf_env__read_pmu_mappings(env);
-		if (status)
+		if (perf_env__read_pmu_mappings(env)) {
+			mutex_unlock(&env->lock);
 			return NULL;
+		}
 	}
+	mappings = env->pmu_mappings;
+	mutex_unlock(&env->lock);
 
-	return env->pmu_mappings;
+	return mappings;
 }
 
 int perf_env__numa_node(struct perf_env *env, struct perf_cpu cpu)
 {
-	if (!env->nr_numa_map) {
+	int nr_numa_map = atomic_load_explicit(&env->nr_numa_map, memory_order_acquire);
+	int node;
+
+	if (nr_numa_map)
+		return cpu.cpu >= 0 && cpu.cpu < nr_numa_map ? env->numa_map[cpu.cpu] : -1;
+
+	mutex_lock(&env->lock);
+	nr_numa_map = atomic_load_explicit(&env->nr_numa_map, memory_order_relaxed);
+	if (!nr_numa_map) {
 		struct numa_node *nn;
 		int i, nr = 0;
 
@@ -1009,14 +1088,14 @@ int perf_env__numa_node(struct perf_env *env, struct perf_cpu cpu)
 		 * it for missing cpus, which return node -1
 		 */
 		env->numa_map = malloc(nr * sizeof(int));
-		if (!env->numa_map)
+		if (!env->numa_map) {
+			mutex_unlock(&env->lock);
 			return -1;
+		}
 
 		for (i = 0; i < nr; i++)
 			env->numa_map[i] = -1;
 
-		env->nr_numa_map = nr;
-
 		for (i = 0; i < env->nr_numa_nodes; i++) {
 			struct perf_cpu tmp;
 			unsigned int j;
@@ -1025,27 +1104,42 @@ int perf_env__numa_node(struct perf_env *env, struct perf_cpu cpu)
 			perf_cpu_map__for_each_cpu(tmp, j, nn->map)
 				env->numa_map[tmp.cpu] = i;
 		}
+
+		atomic_store_explicit(&env->nr_numa_map, nr, memory_order_release);
+		nr_numa_map = nr;
 	}
 
-	return cpu.cpu >= 0 && cpu.cpu < env->nr_numa_map ? env->numa_map[cpu.cpu] : -1;
+	node = cpu.cpu >= 0 && cpu.cpu < nr_numa_map ? env->numa_map[cpu.cpu] : -1;
+	mutex_unlock(&env->lock);
+
+	return node;
 }
 
 bool perf_env__has_pmu_mapping(struct perf_env *env, const char *pmu_name)
 {
-	char *pmu_mapping = env->pmu_mappings, *colon;
+	char *pmu_mapping, *colon;
+	bool ret = false;
+
+	mutex_lock(&env->lock);
+	pmu_mapping = env->pmu_mappings;
+	if (!pmu_mapping)
+		goto out_unlock;
 
 	for (int i = 0; i < env->nr_pmu_mappings; ++i) {
 		if (strtoul(pmu_mapping, &colon, 0) == ULONG_MAX || *colon != ':')
-			goto out_error;
+			goto out_unlock;
 
 		pmu_mapping = colon + 1;
-		if (strcmp(pmu_mapping, pmu_name) == 0)
-			return true;
+		if (strcmp(pmu_mapping, pmu_name) == 0) {
+			ret = true;
+			break;
+		}
 
 		pmu_mapping += strlen(pmu_mapping) + 1;
 	}
-out_error:
-	return false;
+out_unlock:
+	mutex_unlock(&env->lock);
+	return ret;
 }
 
 char *perf_env__find_pmu_cap(struct perf_env *env, const char *pmu_name,
@@ -1113,12 +1207,9 @@ void perf_env__find_br_cntr_info(struct perf_env *env,
 
 bool perf_env__is_x86_amd_cpu(struct perf_env *env)
 {
-	static int is_amd; /* 0: Uninitialized, 1: Yes, -1: No */
+	const char *cpuid = atomic_load_explicit(&env->cpuid, memory_order_acquire);
 
-	if (is_amd == 0)
-		is_amd = env->cpuid && strstarts(env->cpuid, "AuthenticAMD") ? 1 : -1;
-
-	return is_amd >= 1 ? true : false;
+	return cpuid && strstarts(cpuid, "AuthenticAMD");
 }
 
 bool x86__is_amd_cpu(void)
@@ -1136,12 +1227,9 @@ bool x86__is_amd_cpu(void)
 
 bool perf_env__is_x86_intel_cpu(struct perf_env *env)
 {
-	static int is_intel; /* 0: Uninitialized, 1: Yes, -1: No */
-
-	if (is_intel == 0)
-		is_intel = env->cpuid && strstarts(env->cpuid, "GenuineIntel") ? 1 : -1;
+	const char *cpuid = atomic_load_explicit(&env->cpuid, memory_order_acquire);
 
-	return is_intel >= 1 ? true : false;
+	return cpuid && strstarts(cpuid, "GenuineIntel");
 }
 
 bool x86__is_intel_cpu(void)
diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
index 2d0a67ae306f..dbb6ec765ab3 100644
--- a/tools/perf/util/env.h
+++ b/tools/perf/util/env.h
@@ -2,6 +2,7 @@
 #ifndef __PERF_ENV_H
 #define __PERF_ENV_H
 
+#include <stdatomic.h>
 #include <linux/types.h>
 #include <linux/rbtree.h>
 #include "cpumap.h"
@@ -83,12 +84,12 @@ struct perf_env {
 	char			*arch;
 	char			*boot_id;
 	/* e_machine expanded from 16 to 32-bits for alignment. */
-	u32			e_machine;
-	u32			e_flags;
+	_Atomic u32		e_machine;
+	_Atomic u32		e_flags;
 	int			nr_cpus_online;
-	int			nr_cpus_avail;
+	_Atomic int		nr_cpus_avail;
 	char			*cpu_desc;
-	char			*cpuid;
+	_Atomic(char *)		cpuid;
 	unsigned long long	total_mem;
 	unsigned int		msr_pmu_type;
 	unsigned int		max_branches;
@@ -96,7 +97,7 @@ struct perf_env {
 	unsigned int		br_cntr_width;
 	unsigned int		schedstat_version;
 	unsigned int		max_sched_domains;
-	int			kernel_is_64_bit;
+	_Atomic int		kernel_is_64_bit;
 
 	int			nr_cmdline;
 	int			nr_sibling_cores;
@@ -154,7 +155,7 @@ struct perf_env {
 
 	/* For fast cpu to numa node lookup via perf_env__numa_node */
 	int			*numa_map;
-	int			 nr_numa_map;
+	_Atomic int		 nr_numa_map;
 	bool			 offline;
 
 	/* For real clock time reference. */
@@ -195,7 +196,6 @@ bool perf_env__is_same_boot(struct perf_env *env);
 int perf_env__set_cmdline(struct perf_env *env, int argc, const char *argv[]);
 
 int perf_env__read_cpuid(struct perf_env *env);
-int perf_env__read_pmu_mappings(struct perf_env *env);
 int perf_env__nr_pmu_mappings(struct perf_env *env);
 const char *perf_env__pmu_mappings(struct perf_env *env);
 
@@ -210,7 +210,8 @@ int perf_env__read_cpu_topology_map(struct perf_env *env);
 static inline struct cpu_topology_map *
 perf_env__get_cpu_topology(struct perf_env *env, struct perf_cpu cpu)
 {
-	if (env->cpu && cpu.cpu >= 0 && cpu.cpu < env->nr_cpus_avail)
+	if (env->cpu && cpu.cpu >= 0 &&
+	    cpu.cpu < atomic_load_explicit(&env->nr_cpus_avail, memory_order_acquire))
 		return &env->cpu[cpu.cpu];
 	return NULL;
 }
diff --git a/tools/perf/util/event.c b/tools/perf/util/event.c
index ae0ebda42fa4..af25631bd6a1 100644
--- a/tools/perf/util/event.c
+++ b/tools/perf/util/event.c
@@ -840,7 +840,8 @@ int machine__resolve(struct machine *machine, struct addr_location *al,
 		 * (int16_t): without this, e.g. 65536 truncates to 0 and silently
 		 * returns CPU 0's topology.  Can go once perf_cpu.cpu is widened.
 		 */
-		if (env && al->cpu < env->nr_cpus_avail) {
+		if (env && al->cpu < atomic_load_explicit(&env->nr_cpus_avail,
+							  memory_order_acquire)) {
 			struct cpu_topology_map *topo;
 
 			topo = perf_env__get_cpu_topology(env, (struct perf_cpu){ al->cpu });
diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
index 80fa9a896933..bb7b93f24851 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -2080,8 +2080,10 @@ static void print_arch(struct feat_fd *ff, FILE *fp)
 
 static void print_e_machine(struct feat_fd *ff, FILE *fp)
 {
-	fprintf(fp, "# e_machine : %u\n", ff->ph->env.e_machine);
-	fprintf(fp, "#   e_flags : %u\n", ff->ph->env.e_flags);
+	fprintf(fp, "# e_machine : %u\n",
+		atomic_load_explicit(&ff->ph->env.e_machine, memory_order_acquire));
+	fprintf(fp, "#   e_flags : %u\n",
+		atomic_load_explicit(&ff->ph->env.e_flags, memory_order_relaxed));
 }
 
 static void print_cpudesc(struct feat_fd *ff, FILE *fp)
@@ -2092,7 +2094,8 @@ static void print_cpudesc(struct feat_fd *ff, FILE *fp)
 static void print_nrcpus(struct feat_fd *ff, FILE *fp)
 {
 	fprintf(fp, "# nrcpus online : %u\n", ff->ph->env.nr_cpus_online);
-	fprintf(fp, "# nrcpus avail : %u\n", ff->ph->env.nr_cpus_avail);
+	fprintf(fp, "# nrcpus avail : %u\n",
+		atomic_load_explicit(&ff->ph->env.nr_cpus_avail, memory_order_acquire));
 }
 
 static void print_version(struct feat_fd *ff, FILE *fp)
@@ -2575,7 +2578,8 @@ static void print_numa_topology(struct feat_fd *ff, FILE *fp)
 
 static void print_cpuid(struct feat_fd *ff, FILE *fp)
 {
-	fprintf(fp, "# cpuid : %s\n", ff->ph->env.cpuid);
+	fprintf(fp, "# cpuid : %s\n",
+		atomic_load_explicit(&ff->ph->env.cpuid, memory_order_acquire));
 }
 
 static void print_branch_stack(struct feat_fd *ff __maybe_unused, FILE *fp)
@@ -2644,7 +2648,10 @@ static void print_cpu_pmu_caps(struct feat_fd *ff, FILE *fp)
 static void print_pmu_caps(struct feat_fd *ff, FILE *fp)
 {
 	struct perf_env *env = &ff->ph->env;
-	uint16_t e_machine = perf_env__e_machine(env, /*e_flags=*/NULL);
+	uint16_t e_machine = atomic_load_explicit(&env->e_machine, memory_order_acquire);
+
+	if (e_machine == EM_NONE)
+		e_machine = perf_env__e_machine_nocache(env, /*e_flags=*/NULL);
 
 	for (int i = 0; i < env->nr_pmus_with_caps; i++) {
 		struct pmu_caps *pmu_caps = &env->pmu_caps[i];
@@ -3047,9 +3054,28 @@ FEAT_PROCESS_STR_FUN(hostname, hostname);
 FEAT_PROCESS_STR_FUN(osrelease, os_release);
 FEAT_PROCESS_STR_FUN(version, version);
 FEAT_PROCESS_STR_FUN(cpudesc, cpu_desc);
-FEAT_PROCESS_STR_FUN(cpuid, cpuid);
 FEAT_PROCESS_STR_FUN(boot_id, boot_id);
 
+static int process_cpuid(struct feat_fd *ff, void *data __maybe_unused)
+{
+	struct perf_env *env = &ff->ph->env;
+	char *str = do_read_string(ff);
+
+	if (!str)
+		return -ENOMEM;
+
+	/*
+	 * In pipe mode evlist__init_trace_event_sample_raw() may lazily
+	 * populate env->cpuid from the host before HEADER_CPUID arrives;
+	 * replace it during single-threaded header processing.
+	 */
+	mutex_lock(&env->lock);
+	free(atomic_exchange_explicit(&env->cpuid, str, memory_order_release));
+	mutex_unlock(&env->lock);
+
+	return 0;
+}
+
 static int process_arch(struct feat_fd *ff, void *data __maybe_unused)
 {
 	free(ff->ph->env.arch);
@@ -3061,13 +3087,25 @@ static int process_arch(struct feat_fd *ff, void *data __maybe_unused)
 
 static int process_e_machine(struct feat_fd *ff, void *data __maybe_unused)
 {
+	struct perf_env *env = &ff->ph->env;
+	u32 e_machine, e_flags;
 	int ret;
 
-	ret = do_read_u32(ff, &ff->ph->env.e_machine);
+	ret = do_read_u32(ff, &e_machine);
+	if (ret)
+		return ret;
+	if (e_machine > UINT16_MAX)
+		return -EINVAL;
+
+	ret = do_read_u32(ff, &e_flags);
 	if (ret)
 		return ret;
 
-	return do_read_u32(ff, &ff->ph->env.e_flags);
+	mutex_lock(&env->lock);
+	atomic_store_explicit(&env->e_flags, e_flags, memory_order_relaxed);
+	atomic_store_explicit(&env->e_machine, e_machine, memory_order_release);
+	mutex_unlock(&env->lock);
+	return 0;
 }
 
 static int process_tracing_data(struct feat_fd *ff __maybe_unused, void *data __maybe_unused)
@@ -3452,7 +3490,7 @@ static int process_pmu_mappings(struct feat_fd *ff, void *data __maybe_unused)
 {
 	struct perf_env *env = &ff->ph->env;
 	char *name;
-	u32 pmu_num;
+	u32 pmu_num, nr;
 	u32 type;
 	struct strbuf sb;
 
@@ -3476,11 +3514,11 @@ static int process_pmu_mappings(struct feat_fd *ff, void *data __maybe_unused)
 		return -1;
 	}
 
-	env->nr_pmu_mappings = pmu_num;
 	if (strbuf_init(&sb, 128) < 0)
 		return -1;
 
-	while (pmu_num) {
+	nr = pmu_num;
+	while (nr) {
 		if (do_read_u32(ff, &type))
 			goto error;
 
@@ -3488,21 +3526,25 @@ static int process_pmu_mappings(struct feat_fd *ff, void *data __maybe_unused)
 		if (!name)
 			goto error;
 
-		if (strbuf_addf(&sb, "%u:%s", type, name) < 0)
-			goto error;
-		/* include a NULL character at the end */
-		if (strbuf_add(&sb, "", 1) < 0)
+		if (strbuf_addf(&sb, "%u:%s", type, name) < 0 ||
+		    /* include a NULL character at the end */
+		    strbuf_add(&sb, "", 1) < 0) {
+			free(name);
 			goto error;
+		}
 
 		if (!strcmp(name, "msr"))
 			env->msr_pmu_type = type;
 
 		free(name);
-		pmu_num--;
+		nr--;
 	}
 	/* AMD may set it by evlist__has_amd_ibs() from perf_session__new() */
+	mutex_lock(&env->lock);
 	free(env->pmu_mappings);
 	env->pmu_mappings = strbuf_detach(&sb, NULL);
+	env->nr_pmu_mappings = pmu_num;
+	mutex_unlock(&env->lock);
 	return 0;
 
 error:
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 4d9450ef5df8..25606d1cb9ed 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -2300,7 +2300,8 @@ static int perf_session__deliver_event(struct perf_session *session,
 	if ((evsel->core.attr.sample_type & PERF_SAMPLE_CPU) &&
 	    (event->header.type == PERF_RECORD_SAMPLE ||
 	     evsel->core.attr.sample_id_all)) {
-		int nr_cpus_avail = perf_session__env(session)->nr_cpus_avail;
+		int nr_cpus_avail = atomic_load_explicit(&perf_session__env(session)->nr_cpus_avail,
+							 memory_order_acquire);
 
 		/*
 		 * For perf.data files the MAX_NR_CPUS fallback in
@@ -4005,7 +4006,9 @@ int perf_session__cpu_bitmap(struct perf_session *session,
 	unsigned int i;
 	int err = -1;
 	struct perf_cpu_map *map;
-	int nr_cpus = min(perf_session__env(session)->nr_cpus_avail, MAX_NR_CPUS);
+	int nr_cpus = min(atomic_load_explicit(&perf_session__env(session)->nr_cpus_avail,
+					       memory_order_acquire),
+			  MAX_NR_CPUS);
 	struct perf_cpu cpu;
 
 	for (i = 0; i < PERF_TYPE_MAX; ++i) {
@@ -4240,8 +4243,17 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 	 * more accurate threads.
 	 */
 	env = perf_session__env(session);
-	if (env && env->e_machine != EM_NONE)
-		return perf_env__e_machine(env, e_flags);
+	if (env) {
+		u32 e_machine = atomic_load_explicit(&env->e_machine, memory_order_acquire);
+
+		if (e_machine != EM_NONE) {
+			if (e_flags) {
+				*e_flags = atomic_load_explicit(&env->e_flags,
+								memory_order_relaxed);
+			}
+			return e_machine;
+		}
+	}
 
 	/*
 	 * Compute from threads, note this is more accurate than
@@ -4254,8 +4266,21 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 
 	if (args.e_machine != EM_NONE) {
 		if (env) {
-			env->e_machine = args.e_machine;
-			env->e_flags = args.e_flags;
+			u32 cur;
+
+			mutex_lock(&env->lock);
+			cur = atomic_load_explicit(&env->e_machine, memory_order_relaxed);
+			if (cur == EM_NONE) {
+				atomic_store_explicit(&env->e_flags, args.e_flags,
+						      memory_order_relaxed);
+				atomic_store_explicit(&env->e_machine, args.e_machine,
+						      memory_order_release);
+			} else {
+				args.e_machine = cur;
+				args.e_flags = atomic_load_explicit(&env->e_flags,
+								    memory_order_relaxed);
+			}
+			mutex_unlock(&env->lock);
 		}
 		if (e_flags)
 			*e_flags = args.e_flags;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


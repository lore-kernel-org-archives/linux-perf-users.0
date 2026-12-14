Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292078;
	b=PL1ZFJv2IvJwIRRsKogpH7k7ex2VJFJWocgaS0Rzs3GQ1LzQoBoGXbHeOHRkgKaGGOCh
	 9RPsqgxBhK3uyDfnmws+DJRl+hlobF9SH1SiUaOUNaNEaJ2VQNGDRuayh7osrLEUAB2Ul
	 ZG/a3D42GIsFoMj1woQmspX6+ugUPUz7IwtRDdWswBsu+gyihtN1NEQXhYm+cogJBgCKt
	 rLaLFKIJVbpDYT9zhQlZjrbEIqP/2f/OPW6becStBZk87Rhat3lZWpc1XHPbnv4i6Tsza
	 uI9ynfnVf6jAsk0kfGXcyuX4GvZ/lOYB4t3B7BAzc+wIapwHYYJ3xB60cDz9cRXTKJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4xPjwoPjgQTfRZpWX5mW3qGCoT44/Ug9owRjxolPQTg=;
	b=KX1C0iZSwiiQfXgE+fqmWeTagQIpxdHqaEnJ3p1UoFEtyHOGyCOVEzQd5mGNMgrfDBWL
	 TOUUqsjIHuW2LiFVh9wWKWF4yQLaTjAf+ZRX0jjsp/gfDkoWc0YYmOZOR30rkZTp8z46s
	 F7RNyxisf7mrpQoYT0vgjDWZpSu6EtD6GHzr4p3P9J3ULFO0hFviF9rI3HQjEUYteCMVk
	 RO2IPUUbk8Jx+nPnBDl7zNOHI9rvjr+n0GoB+yv59WluXhgWzb2WBBwN1T/NoBC57aza/
	 Vbd6OHFVFtoqQDDlByhHaPID+FOv6DgXtPbYXWjpiTVRlIByKDXFBqJsDu39jzK2voA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gdmjI5Cz;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E24606A324
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E24606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gdmjI5Cz
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c7f887ac6bso296081b6e.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292077; x=1797896877; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xPjwoPjgQTfRZpWX5mW3qGCoT44/Ug9owRjxolPQTg=;
        b=gdmjI5CzZgS2h6FrHiQ/CsQC5KQ+qrA6hunReMPJot7rs9vNbKhOTmzcex+A/xu/xt
         v1JpWSo7A4wc7B/EMBaflExfIFyTI9qgfRaWB/h4gMvewYTQhnOBw4hpg7QqSSrZEcWS
         xyeNTKlMFagsrRi3RLpWrvguHoUq0nlnEw5q5/5L1NdOQxyYeqG/k8vqQvBc0J5A5LBW
         azBWhoPG69N2Ph1VnYSBaS+2w1a1kJjTOJRFk+jqfKp9TO+TQ9M5wPUatEG+jaFLu8UX
         HQskCz5j/E7Hs4xpKGFtfrLtVS2c3svu/UR6HN4aO3eYcTRWlvL12/0rg+4tY8acOqYT
         mKYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292077; x=1797896877;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xPjwoPjgQTfRZpWX5mW3qGCoT44/Ug9owRjxolPQTg=;
        b=YAho7lSL+xtdVxodE1ZVUHsrvGBgK9TDvYGf+LYcQ4ge119E4FFDusoOuNQaBLBTgO
         78i5mhegfNIDCvQUQEyvSVraLL1lO1q1l2w9bjX6KIdls1ntD6oCDKHUarpprthUPpTK
         CQMuI/gV3jf0+UiSXbFK3eSyayzg2QCKv30W5C/8EuF4BQFdqjMOlATwnm2XZH93mOqG
         OxWgGcByJ8p+gqvz4cclsOIllkMjTtEdQFQndYwi2OaeCxsEdNKgL7cmmdCi5X6/2NFf
         4sTdU4kaZX1As0c3db7jtNVJ3Hph9UUYkAL4nNiigJT+M5m5svdyVgXgdNWqfNO/+VJs
         SAew==
X-Forwarded-Encrypted: i=1; AL+hErFilZz2OZGg6h1umTxFgZKRSttcVjPJ1BKSvHJidTqGBDGnalfvMnTlvF34MfC988yywOzCud+qD6SpLk7fcijS@vger.kernel.org
X-Gm-Message-State: APuU4Z/0BAcRyRK1Ec5Uo2QLrt36gQUB9p680r/BRoX8tW5sVDQOZtkZ
	XeHlmnYuRo20rEzXgS81/+BOPTjf762DPzP3m0Ol8JO9YSlSKWoRaOWI8kqQPzaEHxmMMmNP/1l
	x0wZUkrve0w==
X-Received: from oibkm12-n2.prod.google.com ([2002:a05:6808:668c:20b0:502:5cd6:b03a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1711:b0:4ec:77df:f4b1
 with SMTP id 5614622812f47-580405ae3b5mr470093b6e.25.1797292076635; Mon, 14
 Dec 2026 15:47:56 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:33 -0800
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234747.2858617-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234747.2858617-3-irogers@google.com>
Subject: [PATCH v4 02/16] perf env: Make lazy perf_env initialization thread-safe
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Guard lazy initialization of kernel_is_64_bit, nr_cpus_avail, e_machine,
cpuid, nr_pmu_mappings, pmu_mappings, and numa_map in struct perf_env
with env->lock, mark the double-checked fields _Atomic using
<stdatomic.h> acquire/release accesses (including explicit loads on hot
paths and validation of 16-bit e_machine bounds in process_e_machine()),
and use DO_ONCE() to initialize the cached host utsname structure. This
prevents data races when multiple threads concurrently query a shared
struct perf_env.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/env.c     | 255 ++++++++++++++++++++++++++------------
 tools/perf/util/env.h     |  14 ++-
 tools/perf/util/event.c   |   3 +-
 tools/perf/util/header.c  |  12 +-
 tools/perf/util/session.c |  28 ++++-
 5 files changed, 217 insertions(+), 95 deletions(-)

diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index ce1f9ab2c40a..bc426c48fb07 100644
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
 
@@ -569,25 +579,31 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
 int perf_env__read_cpuid(struct perf_env *env)
 {
 	char cpuid[128];
+	char *dup;
 	struct perf_cpu cpu = {-1};
 	int err = get_cpuid(cpuid, sizeof(cpuid), cpu);
 
 	if (err)
 		return err;
 
-	free(env->cpuid);
-	env->cpuid = strdup(cpuid);
-	if (env->cpuid == NULL)
+	dup = strdup(cpuid);
+	if (dup == NULL)
 		return ENOMEM;
+
+	free(atomic_exchange_explicit(&env->cpuid, dup, memory_order_release));
 	return 0;
 }
 
 static int perf_env__read_nr_cpus_avail(struct perf_env *env)
 {
-	if (env->nr_cpus_avail == 0)
-		env->nr_cpus_avail = cpu__max_present_cpu().cpu;
+	int nr_cpus = atomic_load_explicit(&env->nr_cpus_avail, memory_order_relaxed);
 
-	return env->nr_cpus_avail ? 0 : -ENOENT;
+	if (nr_cpus == 0) {
+		nr_cpus = cpu__max_present_cpu().cpu;
+		atomic_store_explicit(&env->nr_cpus_avail, nr_cpus, memory_order_release);
+	}
+
+	return nr_cpus ? 0 : -ENOENT;
 }
 
 static int __perf_env__read_core_pmu_caps(const struct perf_pmu *pmu,
@@ -702,7 +718,21 @@ int perf_env__read_core_pmu_caps(struct perf_env *env)
 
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
@@ -850,7 +880,7 @@ static const char *e_machine_to_perf_arch(uint16_t e_machine)
 	return "unknown";
 }
 
-uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
+static uint16_t __perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
 {
 	uint16_t e_machine = EM_NONE;
 	const char *arch = NULL;
@@ -861,17 +891,11 @@ uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
 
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
 
@@ -881,18 +905,44 @@ uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
 	return e_machine;
 }
 
+uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
+{
+	uint16_t e_machine;
+
+	if (!env)
+		return __perf_env__e_machine_nocache(NULL, e_flags);
+
+	mutex_lock(&env->lock);
+	e_machine = __perf_env__e_machine_nocache(env, e_flags);
+	mutex_unlock(&env->lock);
+
+	return e_machine;
+}
+
 uint16_t perf_env__e_machine(struct perf_env *env, uint32_t *e_flags)
 {
 	uint16_t e_machine;
 	uint32_t local_e_flags = 0;
 
-	if (env && env->e_machine != EM_NONE) {
+	if (!env)
+		return __perf_env__e_machine_nocache(NULL, e_flags);
+
+	e_machine = atomic_load_explicit(&env->e_machine, memory_order_acquire);
+	if (e_machine != EM_NONE) {
 		if (e_flags)
 			*e_flags = env->e_flags;
+		return e_machine;
+	}
 
-		return env->e_machine;
+	mutex_lock(&env->lock);
+	e_machine = atomic_load_explicit(&env->e_machine, memory_order_relaxed);
+	if (e_machine != EM_NONE) {
+		if (e_flags)
+			*e_flags = env->e_flags;
+		mutex_unlock(&env->lock);
+		return e_machine;
 	}
-	e_machine = perf_env__e_machine_nocache(env, &local_e_flags);
+	e_machine = __perf_env__e_machine_nocache(env, &local_e_flags);
 	/*
 	 * Only cache the e_machine in perf_env if env->arch is not NULL.
 	 * If env->arch is NULL, the e_machine is just a fallback to EM_HOST.
@@ -900,10 +950,12 @@ uint16_t perf_env__e_machine(struct perf_env *env, uint32_t *e_flags)
 	 * thread-based session e_machine scanning later in
 	 * perf_session__e_machine().
 	 */
-	if (env && env->arch) {
-		env->e_machine = e_machine;
+	if (env->arch) {
 		env->e_flags = local_e_flags;
+		atomic_store_explicit(&env->e_machine, e_machine, memory_order_release);
 	}
+	mutex_unlock(&env->lock);
+
 	if (e_flags)
 		*e_flags = local_e_flags;
 
@@ -916,13 +968,11 @@ const char *perf_env__arch(struct perf_env *env)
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
@@ -954,46 +1004,70 @@ const char *perf_env__arch_strerrno(uint16_t e_machine, int err)
 
 const char *perf_env__cpuid(struct perf_env *env)
 {
-	int status;
+	const char *cpuid = atomic_load_explicit(&env->cpuid, memory_order_acquire);
+
+	if (cpuid)
+		return cpuid;
 
-	if (!env->cpuid) { /* Assume local operation */
-		status = perf_env__read_cpuid(env);
-		if (status)
+	mutex_lock(&env->lock);
+	cpuid = atomic_load_explicit(&env->cpuid, memory_order_relaxed);
+	if (!cpuid) { /* Assume local operation */
+		if (perf_env__read_cpuid(env)) {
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
 
@@ -1009,14 +1083,14 @@ int perf_env__numa_node(struct perf_env *env, struct perf_cpu cpu)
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
@@ -1025,27 +1099,42 @@ int perf_env__numa_node(struct perf_env *env, struct perf_cpu cpu)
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
@@ -1113,12 +1202,15 @@ void perf_env__find_br_cntr_info(struct perf_env *env,
 
 bool perf_env__is_x86_amd_cpu(struct perf_env *env)
 {
-	static int is_amd; /* 0: Uninitialized, 1: Yes, -1: No */
+	const char *cpuid;
+	bool is_amd;
 
-	if (is_amd == 0)
-		is_amd = env->cpuid && strstarts(env->cpuid, "AuthenticAMD") ? 1 : -1;
+	mutex_lock(&env->lock);
+	cpuid = atomic_load_explicit(&env->cpuid, memory_order_relaxed);
+	is_amd = cpuid && strstarts(cpuid, "AuthenticAMD");
+	mutex_unlock(&env->lock);
 
-	return is_amd >= 1 ? true : false;
+	return is_amd;
 }
 
 bool x86__is_amd_cpu(void)
@@ -1136,12 +1228,15 @@ bool x86__is_amd_cpu(void)
 
 bool perf_env__is_x86_intel_cpu(struct perf_env *env)
 {
-	static int is_intel; /* 0: Uninitialized, 1: Yes, -1: No */
+	const char *cpuid;
+	bool is_intel;
 
-	if (is_intel == 0)
-		is_intel = env->cpuid && strstarts(env->cpuid, "GenuineIntel") ? 1 : -1;
+	mutex_lock(&env->lock);
+	cpuid = atomic_load_explicit(&env->cpuid, memory_order_relaxed);
+	is_intel = cpuid && strstarts(cpuid, "GenuineIntel");
+	mutex_unlock(&env->lock);
 
-	return is_intel >= 1 ? true : false;
+	return is_intel;
 }
 
 bool x86__is_intel_cpu(void)
diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
index 2d0a67ae306f..9ddf08c1883c 100644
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
+	_Atomic u32		e_machine;
 	u32			e_flags;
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
@@ -210,7 +211,8 @@ int perf_env__read_cpu_topology_map(struct perf_env *env);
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
index 80fa9a896933..ec07ea8b9b32 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -3061,13 +3061,21 @@ static int process_arch(struct feat_fd *ff, void *data __maybe_unused)
 
 static int process_e_machine(struct feat_fd *ff, void *data __maybe_unused)
 {
+	u32 e_machine;
 	int ret;
 
-	ret = do_read_u32(ff, &ff->ph->env.e_machine);
+	ret = do_read_u32(ff, &e_machine);
 	if (ret)
 		return ret;
+	if (e_machine > UINT16_MAX)
+		return -EINVAL;
 
-	return do_read_u32(ff, &ff->ph->env.e_flags);
+	ret = do_read_u32(ff, &ff->ph->env.e_flags);
+	if (ret)
+		return ret;
+
+	atomic_store_explicit(&ff->ph->env.e_machine, e_machine, memory_order_release);
+	return 0;
 }
 
 static int process_tracing_data(struct feat_fd *ff __maybe_unused, void *data __maybe_unused)
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 4d9450ef5df8..4912acb6959e 100644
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
@@ -4240,8 +4243,15 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 	 * more accurate threads.
 	 */
 	env = perf_session__env(session);
-	if (env && env->e_machine != EM_NONE)
-		return perf_env__e_machine(env, e_flags);
+	if (env) {
+		u32 e_machine = atomic_load_explicit(&env->e_machine, memory_order_acquire);
+
+		if (e_machine != EM_NONE) {
+			if (e_flags)
+				*e_flags = env->e_flags;
+			return e_machine;
+		}
+	}
 
 	/*
 	 * Compute from threads, note this is more accurate than
@@ -4254,8 +4264,14 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 
 	if (args.e_machine != EM_NONE) {
 		if (env) {
-			env->e_machine = args.e_machine;
-			env->e_flags = args.e_flags;
+			mutex_lock(&env->lock);
+			if (atomic_load_explicit(&env->e_machine,
+						 memory_order_relaxed) == EM_NONE) {
+				env->e_flags = args.e_flags;
+				atomic_store_explicit(&env->e_machine, args.e_machine,
+						      memory_order_release);
+			}
+			mutex_unlock(&env->lock);
 		}
 		if (e_flags)
 			*e_flags = args.e_flags;
-- 
2.56.1.987.g2ec0ab4260-goog


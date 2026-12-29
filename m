Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526217;
	b=V/PdzLYMwW11hoIEH0xHuYMyTrAPpIGazRTJSZdXrhSWHQuINLsUQfgcYU6CdoFSIWaN
	 CO3T1xJ1vnvcYGRtvR88PqpWPTB9w50qaHnq6PgBS8T9SPpglXddl4ohmw/YsMD8zYIcs
	 FpsgLq6QYpkMEETFliX5PjHATCtgsEZHCTqfVGcu3bewv7/ZcG3dTSmxLfAL0JOPUm7PL
	 drdlYyxj1d3B9AKAJqSf0c8bfvYUmnJnfHAnqMCmTmhXePpIUSzv21AowKkn2sRuGJqvx
	 Md5ziGQBxDq8ffB+PMgkuwIg06YHQTp7GcN9AeKhEbTd5wpXSq0FneHpKJxOiSChgKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526217;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X8oH/RcYAaM7lb4RjUR9ZiGOKJz8SM+Br1Ktb302qQQ=;
	b=B3Q0r/p9Xe55hxf4t/6auAdMpNV8uViFdMM1ISVfbJGOw16ddPgyfXHgKWzvqYHRNmEu
	 G0qmPk18y9Cdlmjpb0/+T6Bc3SPCOhJaO55sIPPTW00nsDC6yHhQeMuTJEZfQBOejSAMa
	 Bep95IGTce7KWskyeYEO/6RYjCACR/B9Zm2GmsvO9JKDQEur+ER6MJY1bZpN9RA1O3eKL
	 1zjdO3dP6UE2q5sN4yMATqvuQElJf1ZqGRi8xHWkBA8hGhD1lFf7wd5/vj8dLng4YzZKa
	 8jCCOIhqTcVz+bnWrrn2e5Js+EENZKm/4JDDzy54FZOLCk1fWJxZF5aKYoURYx4mszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76733606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 06:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76733606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f242854902so4151548b3a.1
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 22:36:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526216; x=1799131016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8oH/RcYAaM7lb4RjUR9ZiGOKJz8SM+Br1Ktb302qQQ=;
        b=qLxHP5Dzh49CiaWexvyzY/qtP3A7v6H4UoZrO9J8zAHzj/d+4o1/p1CTShrN0GVMze
         lJyGt+FjMnojXAXsk9enCrTlXSCM7/cwUrEWMUN1Z/Z/cRxrNbCtexm1jA9eVgbNYyl5
         ACbgQ1NBVAtJgwocXQetCZKphlxcM8X6WQR5O/v+pevMcvixoh+FwvLjdUmWG8aqTzK1
         miWhf0X8Pg10fMH/KUQ2DqeukdGCs3mADEKyvbdfCG+DB31qrww6uizQQQWu4i/z34k1
         t/9D0I1I+emo4yLTWuepsocADYKTCRNRIrsorK2Ptst67Sxl5lVy9KUmrmSRz8MTmrpq
         kixg==
X-Forwarded-Encrypted: i=1; AL+hErHf6nnIZiR8Dkm3/9qEtBobbwgghpgXRO80wj7ZiDNfD/ilTSG7PCnU2mA8Ng1fHiVEkgPi6IkV0F5NdgGp9xeX@vger.kernel.org
X-Gm-Message-State: AB4q+uG6MbsUdslWC7fHN32e518oe3SDVkjZZQ0cFp+nhgEJt9h+wHej
	roRW97M5a/fPW2vETHwVaSmM7JTgf4vVRiZdGHqbtaIgMhhv+L7Iz9cA
X-Gm-Gg: AZFdTZeN8kdVoZg/FkDDabe3xMAB8JDuLj5z8VrnULt4iYdvJr48GmCYnZJav1K3Mdi
	ezpB6SF58HaYrUrkX7jYrSXfzb7fmZOCGE9x5V74Cb7Vz7sqzjX7M2RvBfNAoBDmKI8LbRWVhrT
	LZbtTn2m95nhhP00iR0hGdvxX6QfpsSuAHfTcFNqwsLHw/6ozSCyeaIG26WS76YgzrNo4KlnqKn
	2iYNJ06IVb8Vs0tlhQgUzSEATMrVO3PCtEnIzR2K+Lz4WG8M+Pk4/hkNQffp8eWYDQn7zLCaR/U
	wJxxD8vocRfNqikZ3/rjmiChzfWhn63nV0zY1TWQQBbvBl6zIRdX0rXdCCrLdTHLwaj8mY3apQ1
	1zv1aFCyA/WmTAUE3roxjmPYxyhe7XZBwXPjB42KJXwz5OigUpBgN09hYdBUUJzy0qb8WOtJ/O3
	Thd7edE2C5XyA8qjcuUR5d9OthGS7NA4BEmp/6kWb5nc2ZEXS/5MM6bst+x6G9gxZzFOVgNp4nU
	7yck/sKCMvlj4ZkKstMTd2Ol6BctS7e8LKhLwWqvzb8SSg8XiSWtKKY+IAs58zj7E0h4ecdT6N4
	R8MAFC90Jtcp4Em0FhVuWPae50LyWhR35TR8MAe9cCI57Si5u/xhokr205l9iPckGpN5t/MROBa
	DA6U8CQo5G9hVsHb5u9cfTw==
X-Received: by 2002:a05:6a00:896:b0:8f2:2768:25d5 with SMTP id d2e1a72fcca58-8f274c6d3ddmr19352523b3a.9.1798526215437;
        Mon, 28 Dec 2026 22:36:55 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:36:55 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v4 4/7] cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics
Date: Tue, 29 Dec 2026 14:36:04 +0800
Message-Id: <20261229063607.31193-5-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

During CPU hotplug bringup or teardown, the lockup detector on the
target AP is offline or not yet active. Because wait_for_ap_thread()
waits indefinitely with wait_for_completion(), an AP wedged in a
CPUHP_AP_* callback causes a silent hang on the control CPU without
identifying the stuck state or capturing the AP's stack.

Add a configurable core parameter cpuhp_ap_timeout (default 15 seconds,
0 disables) and poll completion in wait_for_ap_thread() using
wait_for_completion_timeout() with overflow-safe clamping. Upon
timeout, log the exact CPU number, state ID, step name, direction, and
elapsed seconds. Select st->thread vs idle_thread_get(cpu) according to
whether the caller is waiting on the per-CPU cpuhp thread or the AP
idle task (independently of cpu_online(cpu)), while still invoking
trigger_single_cpu_backtrace(cpu) when cpu_online(cpu) is true, capping
each diagnostic path to 3 attempts while preserving state machine
integrity until the AP completes.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   8 ++
 include/linux/cpuhotplug.h                    |   7 +
 kernel/cpu.c                                  | 132 +++++++++++++++---
 3 files changed, 131 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index e2aa90614d71..a6869aca7697 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1050,6 +1050,14 @@ Kernel parameters
 				  keep the firmware configuration (default)
 			An unrecognized value is ignored with a warning.
 
+	cpuhp_ap_timeout=
+			[KNL,SMP]
+			Format: <uint>
+			Timeout interval in seconds for waiting on a target
+			AP thread to complete a CPU hotplug state transition
+			before logging the stuck cpuhp step and triggering a
+			single-CPU backtrace (default: 15, 0 disables).
+
 	cpuidle.off=1	[CPU_IDLE]
 			disable the cpuidle sub-system
 
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..3906a79ae967 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -496,6 +496,13 @@ static inline int cpuhp_state_remove_instance_nocalls(enum cpuhp_state state,
 
 #ifdef CONFIG_SMP
 void cpuhp_online_idle(enum cpuhp_state state);
+#if IS_ENABLED(CONFIG_KUNIT)
+enum cpuhp_state cpuhp_ap_stall_state(bool single,
+				      enum cpuhp_state active_state,
+				      enum cpuhp_state cb_state,
+				      enum cpuhp_state cur_state);
+const char *cpuhp_ap_stall_step_name(enum cpuhp_state state);
+#endif
 #else
 static inline void cpuhp_online_idle(enum cpuhp_state state) { }
 #endif
diff --git a/kernel/cpu.c b/kernel/cpu.c
index cb08b1784f54..0e0da5c4b41a 100644
--- a/kernel/cpu.c
+++ b/kernel/cpu.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/notifier.h>
 #include <linux/sched/signal.h>
+#include <linux/sched/debug.h>
 #include <linux/sched/hotplug.h>
 #include <linux/sched/isolation.h>
 #include <linux/sched/task.h>
@@ -27,6 +28,8 @@
 #include <linux/lockdep.h>
 #include <linux/tick.h>
 #include <linux/irq.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/nmi.h>
 #include <linux/smpboot.h>
 #include <linux/relay.h>
@@ -58,6 +61,7 @@
  *		single entry callback for install/remove
  * @last:	For multi-instance rollback, remember how far we got
  * @cb_state:	The state for a single callback (install/uninstall)
+ * @active_state: Currently executing callback state, or CPUHP_INVALID
  * @result:	Result of the operation
  * @ap_sync_state:	State for AP synchronization
  * @done_up:	Signal completion to the issuer of the task for cpu-up
@@ -76,6 +80,7 @@ struct cpuhp_cpu_state {
 	struct hlist_node	*node;
 	struct hlist_node	*last;
 	enum cpuhp_state	cb_state;
+	enum cpuhp_state	active_state;
 	int			result;
 	atomic_t		ap_sync_state;
 	struct completion	done_up;
@@ -85,6 +90,9 @@ struct cpuhp_cpu_state {
 
 static DEFINE_PER_CPU(struct cpuhp_cpu_state, cpuhp_state) = {
 	.fail = CPUHP_INVALID,
+#ifdef CONFIG_SMP
+	.active_state = CPUHP_INVALID,
+#endif
 };
 
 #ifdef CONFIG_SMP
@@ -154,6 +162,19 @@ static bool cpuhp_step_empty(bool bringup, struct cpuhp_step *step)
 	return bringup ? !step->startup.single : !step->teardown.single;
 }
 
+#ifdef CONFIG_SMP
+static inline void cpuhp_set_active_state(struct cpuhp_cpu_state *st,
+					  enum cpuhp_state state)
+{
+	WRITE_ONCE(st->active_state, state);
+}
+#else
+static inline void cpuhp_set_active_state(struct cpuhp_cpu_state *st,
+					  enum cpuhp_state state)
+{
+}
+#endif
+
 /**
  * cpuhp_invoke_callback - Invoke the callbacks for a given state
  * @cpu:	The cpu for which the callback should be invoked
@@ -186,6 +207,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		return 0;
 	}
 
+	cpuhp_set_active_state(st, state);
+
 	if (!step->multi_instance) {
 		WARN_ON_ONCE(lastp && *lastp);
 		cb = bringup ? step->startup.single : step->teardown.single;
@@ -193,7 +216,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_enter(cpu, st->target, state, cb);
 		ret = cb(cpu);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 	cbm = bringup ? step->startup.multi : step->teardown.multi;
 
@@ -203,7 +226,7 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		trace_cpuhp_multi_enter(cpu, st->target, state, cbm, node);
 		ret = cbm(cpu, node);
 		trace_cpuhp_exit(cpu, st->state, state, ret);
-		return ret;
+		goto out;
 	}
 
 	/* State transition. Invoke on all instances */
@@ -220,18 +243,19 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 				goto err;
 
 			*lastp = node;
-			return ret;
+			goto out;
 		}
 		cnt++;
 	}
 	if (lastp)
 		*lastp = NULL;
-	return 0;
+	ret = 0;
+	goto out;
 err:
 	/* Rollback the instances if one failed */
 	cbm = !bringup ? step->startup.multi : step->teardown.multi;
 	if (!cbm)
-		return ret;
+		goto out;
 
 	hlist_for_each(node, &step->list) {
 		if (!cnt--)
@@ -245,6 +269,8 @@ static int cpuhp_invoke_callback(unsigned int cpu, enum cpuhp_state state,
 		 */
 		WARN_ON_ONCE(rollback_ret);
 	}
+out:
+	cpuhp_set_active_state(st, CPUHP_INVALID);
 	return ret;
 }
 
@@ -266,10 +292,84 @@ static bool cpuhp_is_ap_state(enum cpuhp_state state)
 	return state > CPUHP_BRINGUP_CPU && state != CPUHP_TEARDOWN_CPU;
 }
 
-static inline void wait_for_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
+static unsigned int cpuhp_ap_timeout = 15;
+core_param(cpuhp_ap_timeout, cpuhp_ap_timeout, uint, 0644);
+
+VISIBLE_IF_KUNIT enum cpuhp_state
+cpuhp_ap_stall_state(bool single, enum cpuhp_state active_state,
+		     enum cpuhp_state cb_state, enum cpuhp_state cur_state)
+{
+	if (active_state != CPUHP_INVALID)
+		return active_state;
+	return single ? cb_state : cur_state;
+}
+EXPORT_SYMBOL_IF_KUNIT(cpuhp_ap_stall_state);
+
+VISIBLE_IF_KUNIT const char *cpuhp_ap_stall_step_name(enum cpuhp_state state)
+{
+	struct cpuhp_step *step;
+
+	if (state < CPUHP_OFFLINE || state > CPUHP_ONLINE)
+		return "unnamed";
+	step = cpuhp_get_step(state);
+	return (step && step->name) ? step->name : "unnamed";
+}
+EXPORT_SYMBOL_IF_KUNIT(cpuhp_ap_stall_step_name);
+
+static inline void wait_for_ap_thread(unsigned int cpu,
+				      struct cpuhp_cpu_state *st, bool bringup,
+				      bool ap_thread)
 {
 	struct completion *done = bringup ? &st->done_up : &st->done_down;
-	wait_for_completion(done);
+	unsigned int bt_count = 0, task_dump_count = 0;
+	ktime_t start = ktime_get();
+
+	for (;;) {
+		unsigned long timeout_sec = READ_ONCE(cpuhp_ap_timeout);
+		enum cpuhp_state state;
+		u64 elapsed;
+
+		if (!timeout_sec) {
+			wait_for_completion(done);
+			return;
+		}
+
+		timeout_sec = min_t(unsigned long, timeout_sec,
+				    MAX_JIFFY_OFFSET / HZ);
+		if (wait_for_completion_timeout(done,
+						secs_to_jiffies(timeout_sec)))
+			return;
+
+		elapsed = ktime_divns(ktime_sub(ktime_get(), start),
+				      NSEC_PER_SEC);
+		state = cpuhp_ap_stall_state(READ_ONCE(st->single),
+					     READ_ONCE(st->active_state),
+					     READ_ONCE(st->cb_state),
+					     /* AP updates st->state with plain writes */
+					     data_race(READ_ONCE(st->state)));
+
+		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s for %llus\n",
+			 cpu, state, cpuhp_ap_stall_step_name(state),
+			 bringup ? "bringup" : "teardown", elapsed);
+		if (task_dump_count < 3) {
+			struct task_struct *task;
+
+			task_dump_count++;
+			if (ap_thread) {
+				task = st->thread;
+			} else {
+				task = idle_thread_get(cpu);
+				if (IS_ERR_OR_NULL(task))
+					task = st->thread;
+			}
+			if (task)
+				sched_show_task(task);
+		}
+		if (cpu_online(cpu) && bt_count < 3) {
+			bt_count++;
+			trigger_single_cpu_backtrace(cpu);
+		}
+	}
 }
 
 static inline void complete_ap_thread(struct cpuhp_cpu_state *st, bool bringup)
@@ -763,7 +863,7 @@ cpuhp_reset_state(int cpu, struct cpuhp_cpu_state *st,
 }
 
 /* Regular hotplug invocation of the AP hotplug thread */
-static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
+static void __cpuhp_kick_ap(unsigned int cpu, struct cpuhp_cpu_state *st)
 {
 	if (!st->single && st->state == st->target)
 		return;
@@ -776,7 +876,7 @@ static void __cpuhp_kick_ap(struct cpuhp_cpu_state *st)
 	smp_mb();
 	st->should_run = true;
 	wake_up_process(st->thread);
-	wait_for_ap_thread(st, st->bringup);
+	wait_for_ap_thread(cpu, st, st->bringup, true);
 }
 
 static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
@@ -786,10 +886,10 @@ static int cpuhp_kick_ap(int cpu, struct cpuhp_cpu_state *st,
 	int ret;
 
 	prev_state = cpuhp_set_state(cpu, st, target);
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 	if ((ret = st->result)) {
 		cpuhp_reset_state(cpu, st, prev_state);
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	return ret;
@@ -800,7 +900,7 @@ static int bringup_wait_for_ap_online(unsigned int cpu)
 	struct cpuhp_cpu_state *st = per_cpu_ptr(&cpuhp_state, cpu);
 
 	/* Wait for the CPU to reach CPUHP_AP_ONLINE_IDLE */
-	wait_for_ap_thread(st, true);
+	wait_for_ap_thread(cpu, st, true, false);
 	if (WARN_ON_ONCE((!cpu_online(cpu))))
 		return -ECANCELED;
 
@@ -1159,7 +1259,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 	st->cb_state = state;
 	st->single = true;
 
-	__cpuhp_kick_ap(st);
+	__cpuhp_kick_ap(cpu, st);
 
 	/*
 	 * If we failed and did a partial, do a rollback.
@@ -1168,7 +1268,7 @@ cpuhp_invoke_ap_callback(int cpu, enum cpuhp_state state, bool bringup,
 		st->rollback = true;
 		st->bringup = !bringup;
 
-		__cpuhp_kick_ap(st);
+		__cpuhp_kick_ap(cpu, st);
 	}
 
 	/*
@@ -1330,7 +1430,7 @@ static int takedown_cpu(unsigned int cpu)
 	 *
 	 * Wait for the stop thread to go away.
 	 */
-	wait_for_ap_thread(st, false);
+	wait_for_ap_thread(cpu, st, false, false);
 	BUG_ON(st->state != CPUHP_AP_IDLE_DEAD);
 
 	/* Interrupts are moved away from the dying cpu, reenable alloc/free */
@@ -1457,7 +1557,7 @@ static int __ref _cpu_down(unsigned int cpu, int tasks_frozen,
 	if (ret && st->state < prev_state) {
 		if (st->state == CPUHP_TEARDOWN_CPU) {
 			cpuhp_reset_state(cpu, st, prev_state);
-			__cpuhp_kick_ap(st);
+			__cpuhp_kick_ap(cpu, st);
 		} else {
 			WARN(1, "DEAD callback error for CPU%d", cpu);
 		}
-- 
2.32.0


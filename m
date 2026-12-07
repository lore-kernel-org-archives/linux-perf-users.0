Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.0.186.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612322;
	b=BGxeIitkz+yDJB6m5vFhKC9Cr47YGMzfKoYCzXXlsPJBRXSfDqFuT4apWbRG+hPM11ZV
	 7d4fnB7r4vN+6RadFuKglZizHl5Lur1lVs2Au17r9jBiRuiDC3iGSkCIQnUDG4tXHWqNW
	 wgvlLTJxjVVDXmd5fqxOylXGasTN48RJ2MEGmr+e0skHswc98rET/MD/qvSxfz7kq3Se9
	 FjRp2hqewUla9ISvaQCcPICM3gN0rFcHaPaaxs1fR6uJ5C31WNBoXqvOreBmVlCpypKQF
	 MD+1xEFMt4b+G+2/+upKvkCaxTWYAl5TDdLycYKEqDGX59SZr+6KVT9aApTP98mxusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612322;
	h=DMARC-Filter:DKIM-Signature:X-Thread-Info:x-xsSpam:Received:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ryc96QEhqD3dH871189mz+BUcscnrABi413sT0uHM0M=;
	b=EYOHwsyB3FCVDzYDcNoc1v7PYJlzheeQdrrKXIsXOn5vDENNAaplf09602q/Ge2prNva
	 ttBFNDJ2rNqLzq4wGbLVMp1RUmb75clhPuSYaxOE+TUwY5I+juLQdVObvD5KnQcJOFPNb
	 +nOV22CmoIf9/E3VXVb83vgMepx7R8IViQMSOYG2RsWpyyylIa350DriPr1ryjbIhrBPq
	 hXqe/LPcr9bA4TApppiVU6QvIUp7xMgIJtrdyT9Cva5aDapZ3xeqLDBQZuA84GmOGN+d+
	 wxEFobdOycsltY4L7A3mviKShWfc+xBb+Z25l+ggnt0yWG0SwpJlMDiUL4tukasxtnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nalramli.com;
	spf=pass smtp.mailfrom=email-od.com;
	dkim=pass header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=WQoM7T4u;
	arc=none smtp.remote-ip=142.0.186.134
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3322E606A680
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3322E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nalramli.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email-od.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=WQoM7T4u
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796612321; x=1799204321;
	h=content-transfer-encoding:mime-version:references:in-reply-to:message-id:date:subject:cc:to:from:x-thread-info:subject:to:from:cc:reply-to;
	bh=ryc96QEhqD3dH871189mz+BUcscnrABi413sT0uHM0M=;
	b=WQoM7T4ugFaWXCAhgg6Bu04F7aHw2VuoLIkP8+y7jqJRgxsB9350ekrFxrshqCihIypchZMe8D56727D7ovynGZshZmRBUfnDuC1K+8JvN6r4bOl7STCkBpjwROU4DtYj9ZGihlyXWk2RtsKT/Mac4feuV1RdTx2JcvD1q+OylQ=
X-Thread-Info: NDUwNC4xMi4zODNiZjAwMDBlNTllOTEubGludXgtcGVyZi11c2Vycz12Z2VyLmtlcm5lbC5vcmc=
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from LenovoSlim7ProX-1.. (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 3C5BE2CE04ED;
	Sun,  6 Dec 2026 21:58:30 -0500 (EST)
From: "Nabil S. Alramli" <dev@nalramli.com>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	kees@kernel.org,
	akpm@linux-foundation.org,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	shuah@kernel.org,
	oleg@redhat.com,
	elver@google.com,
	brauner@kernel.org,
	tglx@kernel.org,
	dev@nalramli.com
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC mm/fs 1/1] mm, fs: Implement page cache pinning in fadvise
Date: Sun,  6 Dec 2026 21:58:25 -0500
Message-ID: <20261207025825.1253994-2-dev@nalramli.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207025825.1253994-1-dev@nalramli.com>
References: <20261207025825.1253994-1-dev@nalramli.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Add two new advice values to the fadvise syscall. The POSIX_FADV_PIN advi=
ce
loads the specified pages into the page cache by iteratively calling
fadvise using the POSIX_FADV_WILLNEED advice, and then pins them by addin=
g
a refcount to their associated folios. On the other hand, the advice
POSIX_FADV_UNPIN removes the pins from the pages by decrementing the
refcount on their folios. The folios are tracked in struct task_struct an=
d
cleaned up automatically if needed.

Signed-off-by: Nabil S. Alramli <dev@nalramli.com>
---
 include/linux/sched.h                         |   9 +
 include/linux/sched/task.h                    |   5 +
 include/uapi/linux/fadvise.h                  |   3 +
 kernel/fork.c                                 |  69 ++
 mm/fadvise.c                                  |  54 +
 .../trace/beauty/include/uapi/linux/fadvise.h |   3 +
 tools/testing/selftests/mm/Makefile           |   1 +
 tools/testing/selftests/mm/fadvise_pin.c      | 967 ++++++++++++++++++
 8 files changed, 1111 insertions(+)
 create mode 100644 tools/testing/selftests/mm/fadvise_pin.c

diff --git a/include/linux/sched.h b/include/linux/sched.h
index adde12445b41..b47f444a9a89 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -833,6 +833,11 @@ struct task_ipi_mask {
 struct task_ipi_mask { };
 #endif
=20
+struct task_pinned_node {
+	struct folio *folio;
+	struct list_head node;
+};
+
 struct task_struct {
 #ifdef CONFIG_THREAD_INFO_IN_TASK
 	/*
@@ -1690,6 +1695,10 @@ struct task_struct {
 	/* CPU-specific state of this task: */
 	struct thread_struct		thread;
=20
+#define TASK_PINNED_FOLIOS_HASH_SIZE 64
+	/* type of list is struct task_pinned_node */
+	struct list_head pinned_folios[TASK_PINNED_FOLIOS_HASH_SIZE];
+
 	/*
 	 * New fields for task_struct should be added above here, so that
 	 * they are included in the randomized portion of task_struct.
diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
index 90ed5bc3c7af..22bce7499ada 100644
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -122,6 +122,11 @@ static inline struct task_struct *tryget_task_struct=
(struct task_struct *t)
 	return refcount_inc_not_zero(&t->usage) ? t : NULL;
 }
=20
+extern int task_pinned_folios_insert(struct task_struct *tsk,
+				     struct folio *folio);
+extern int task_pinned_folios_remove(struct task_struct *tsk,
+				     struct folio *folio);
+
 extern void __put_task_struct(struct task_struct *t);
 extern void __put_task_struct_rcu_cb(struct rcu_head *rhp);
=20
diff --git a/include/uapi/linux/fadvise.h b/include/uapi/linux/fadvise.h
index 0862b87434c2..5727757032dc 100644
--- a/include/uapi/linux/fadvise.h
+++ b/include/uapi/linux/fadvise.h
@@ -19,4 +19,7 @@
 #define POSIX_FADV_NOREUSE	5 /* Data will be accessed once.  */
 #endif
=20
+#define POSIX_FADV_PIN		8 /* Pin these pages.  */
+#define POSIX_FADV_UNPIN	9 /* Unpin these pages.  */
+
 #endif	/* FADVISE_H_INCLUDED */
diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f2611..9fc205508638 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -112,6 +112,7 @@
 #include <linux/unwind_deferred.h>
 #include <linux/pgalloc.h>
 #include <linux/uaccess.h>
+#include <linux/jhash.h>
=20
 #include <asm/mmu_context.h>
 #include <asm/cacheflush.h>
@@ -563,6 +564,49 @@ void free_task(struct task_struct *tsk)
 }
 EXPORT_SYMBOL(free_task);
=20
+int task_pinned_folios_insert(struct task_struct *tsk, struct folio *fol=
io)
+{
+	void *ptr =3D folio;
+	u32 pos =3D jhash(&ptr, sizeof(ptr), 0) % TASK_PINNED_FOLIOS_HASH_SIZE;
+	struct task_pinned_node *p =3D NULL;
+
+	p =3D kmalloc_obj(*p, GFP_ATOMIC);
+	if (!p)
+		return -ENOMEM;
+	p->folio =3D folio;
+
+	task_lock(tsk);
+	/* each insert is stored separately and duplicates are allowed */
+	list_add(&p->node, &tsk->pinned_folios[pos]);
+	task_unlock(tsk);
+	return 0;
+}
+EXPORT_SYMBOL(task_pinned_folios_insert);
+
+int task_pinned_folios_remove(struct task_struct *tsk, struct folio *fol=
io)
+{
+	void *ptr =3D folio;
+	u32 pos =3D jhash(&ptr, sizeof(ptr), 0) % TASK_PINNED_FOLIOS_HASH_SIZE;
+	struct task_pinned_node *p =3D NULL;
+	int ret =3D -ENOENT;
+
+	task_lock(tsk);
+
+	list_for_each_entry(p, &tsk->pinned_folios[pos], node) {
+		if (p->folio =3D=3D folio) {
+			list_del(&p->node);
+			kfree(p);
+			ret =3D 0;
+			break;
+		}
+	}
+
+	task_unlock(tsk);
+
+	return ret;
+}
+EXPORT_SYMBOL(task_pinned_folios_remove);
+
 void dup_mm_exe_file(struct mm_struct *mm, struct mm_struct *oldmm)
 {
 	struct file *exe_file;
@@ -763,6 +807,25 @@ static inline void put_signal_struct(struct signal_s=
truct *sig)
 		free_signal_struct(sig);
 }
=20
+static inline void task_pinned_pages_free(struct task_struct *tsk)
+{
+	struct task_pinned_node *tmp =3D NULL;
+	struct task_pinned_node *p =3D NULL;
+	size_t i =3D 0;
+
+	task_lock(tsk);
+
+	for (i =3D 0; i < TASK_PINNED_FOLIOS_HASH_SIZE; i++) {
+		list_for_each_entry_safe(p, tmp, &tsk->pinned_folios[i], node) {
+			unpin_user_folio(p->folio, 1);
+			list_del(&p->node);
+			kfree(p);
+		}
+	}
+
+	task_unlock(tsk);
+}
+
 void __put_task_struct(struct task_struct *tsk)
 {
 	WARN_ON(!tsk->exit_state);
@@ -778,6 +841,7 @@ void __put_task_struct(struct task_struct *tsk)
 	delayacct_tsk_free(tsk);
 	put_signal_struct(tsk->signal);
 	sched_core_free(tsk);
+	task_pinned_pages_free(tsk);
 	free_task(tsk);
 }
 EXPORT_SYMBOL_GPL(__put_task_struct);
@@ -900,6 +964,7 @@ void set_task_stack_end_magic(struct task_struct *tsk=
)
 static struct task_struct *dup_task_struct(struct task_struct *orig, int=
 node)
 {
 	struct task_struct *tsk;
+	size_t i;
 	int err;
=20
 	if (node =3D=3D NUMA_NO_NODE)
@@ -1004,6 +1069,10 @@ static struct task_struct *dup_task_struct(struct =
task_struct *orig, int node)
 	RCU_INIT_POINTER(tsk->bpf_storage, NULL);
 	tsk->bpf_ctx =3D NULL;
 #endif
+
+	for (i =3D 0; i < TASK_PINNED_FOLIOS_HASH_SIZE; i++)
+		INIT_LIST_HEAD(&tsk->pinned_folios[i]);
+
 	return tsk;
=20
 free_ipi_mask:
diff --git a/mm/fadvise.c b/mm/fadvise.c
index b63fe21416ff..3d582e0dbcb9 100644
--- a/mm/fadvise.c
+++ b/mm/fadvise.c
@@ -37,6 +37,8 @@ int generic_fadvise(struct file *file, loff_t offset, l=
off_t len, int advice)
 	pgoff_t start_index;
 	pgoff_t end_index;
 	unsigned long nrpages;
+	size_t i =3D 0;
+	unsigned long nrpages_max =3D 0UL;
=20
 	inode =3D file_inode(file);
 	if (S_ISFIFO(inode->i_mode))
@@ -56,6 +58,8 @@ int generic_fadvise(struct file *file, loff_t offset, l=
off_t len, int advice)
 		case POSIX_FADV_WILLNEED:
 		case POSIX_FADV_NOREUSE:
 		case POSIX_FADV_DONTNEED:
+		case POSIX_FADV_PIN:
+		case POSIX_FADV_UNPIN:
 			/* no bad return value, but ignore advice */
 			break;
 		default:
@@ -168,6 +172,56 @@ int generic_fadvise(struct file *file, loff_t offset=
, loff_t len, int advice)
 						end_index);
 			}
 		}
+		break;
+	case POSIX_FADV_PIN:
+		start_index =3D offset >> PAGE_SHIFT;
+		end_index =3D endbyte >> PAGE_SHIFT;
+		nrpages =3D end_index - start_index + 1;
+
+		nrpages_max =3D max_t(unsigned long, bdi->io_pages,
+							file->f_ra.ra_pages);
+		nrpages_max =3D min_t(unsigned long, nrpages, nrpages_max);
+
+		for (i =3D 0; i < nrpages; i +=3D nrpages_max) {
+			unsigned long nrpages_to_ra =3D min_t(unsigned long,
+							    nrpages - i,
+							    nrpages_max);
+			generic_fadvise(file, offset + i * PAGE_SIZE,
+					nrpages_to_ra * PAGE_SIZE,
+					POSIX_FADV_WILLNEED);
+		}
+
+		for (i =3D 0; i < nrpages; i++) {
+			struct folio *folio =3D filemap_get_entry(
+				mapping, start_index + i);
+			if (folio && !xa_is_value(folio)) {
+				if (!try_grab_folio(folio, 1, FOLL_PIN)) {
+					if (task_pinned_folios_insert(current, folio))
+						unpin_user_folio(folio, 1);
+				}
+
+				folio_put(folio);
+			}
+		}
+
+		break;
+	case POSIX_FADV_UNPIN:
+		start_index =3D offset >> PAGE_SHIFT;
+		end_index =3D endbyte >> PAGE_SHIFT;
+		nrpages =3D end_index - start_index + 1;
+
+		for (i =3D 0; i < nrpages; i++) {
+			struct folio *folio =3D filemap_get_entry(
+				mapping, start_index + i);
+
+			if (folio && !xa_is_value(folio)) {
+				if (!task_pinned_folios_remove(current, folio))
+					unpin_user_folio(folio, 1);
+
+				folio_put(folio);
+			}
+		}
+
 		break;
 	default:
 		return -EINVAL;
diff --git a/tools/perf/trace/beauty/include/uapi/linux/fadvise.h b/tools=
/perf/trace/beauty/include/uapi/linux/fadvise.h
index 0862b87434c2..5727757032dc 100644
--- a/tools/perf/trace/beauty/include/uapi/linux/fadvise.h
+++ b/tools/perf/trace/beauty/include/uapi/linux/fadvise.h
@@ -19,4 +19,7 @@
 #define POSIX_FADV_NOREUSE	5 /* Data will be accessed once.  */
 #endif
=20
+#define POSIX_FADV_PIN		8 /* Pin these pages.  */
+#define POSIX_FADV_UNPIN	9 /* Unpin these pages.  */
+
 #endif	/* FADVISE_H_INCLUDED */
diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftest=
s/mm/Makefile
index 0ea72e997934..b05a182322e5 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -109,6 +109,7 @@ TEST_GEN_FILES +=3D folio_order_check
 TEST_GEN_FILES +=3D khugepaged_sync_check
 TEST_GEN_FILES +=3D khugepaged_race
 TEST_GEN_FILES +=3D soft-dirty
+TEST_GEN_FILES +=3D fadvise_pin
=20
 ifeq ($(ARCH),x86_64)
 CAN_BUILD_I386 :=3D $(shell ./../x86/check_cc.sh "$(CC)" ../x86/trivial_=
32bit_program.c -m32)
diff --git a/tools/testing/selftests/mm/fadvise_pin.c b/tools/testing/sel=
ftests/mm/fadvise_pin.c
new file mode 100644
index 000000000000..20158d69e8cd
--- /dev/null
+++ b/tools/testing/selftests/mm/fadvise_pin.c
@@ -0,0 +1,967 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/**
+ * @file
+ *
+ * @author Nabil S. Alramli
+ */
+
+/*
+ * Test for POSIX_FADV_PIN / POSIX_FADV_UNPIN. The test opens two sets
+ * of files, and launches a thread for each file to continuously run IO
+ * operations. One set of files is pinned while the other is not. Option=
ally,
+ * the test can allocate a variable sized buffer to induce memory pressu=
re. At
+ * the end of the test, the total number of IO operations is reported fo=
r each
+ * set, therefore allowing us to compare the pinned vs. non-pinned set.
+ *
+ * Example command line, on a machine with 1GB of physical memory, consu=
me
+ * 512MB then run the test on all cores for 10 seconds using 4MB buffers=
.
+ *
+ * ./fadvise_pin \
+ *   --num-threads $(nproc) \
+ *   --io-buffer-size $((4*1024*1024)) \
+ *   --timeout_s 10 \
+ *   --writer-init-disable \
+ *   --writer-disable \
+ *   --consume $((512*1024*1024))
+ */
+
+#include <stdio.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <time.h>
+#include <assert.h>
+#include <getopt.h>
+#include <linux/limits.h>
+#include <limits.h>
+#include <pthread.h>
+#include <signal.h>
+#include <sys/resource.h>
+
+#ifndef ARRAY_SIZE
+#define ARRAY_SIZE(a)	(sizeof(a) / sizeof(a[0]))
+#endif
+
+#ifndef MIN
+#define MIN(X, Y) ((X) < (Y) ? (X) : (Y))
+#define MAX(X, Y) ((X) > (Y) ? (X) : (Y))
+#endif
+
+#define POSIX_FADV_PIN		8 /* Pin these pages.  */
+#define POSIX_FADV_UNPIN	9 /* Unpin these pages.  */
+
+#define LOG(level, fmt, ...) \
+	do { \
+		struct timespec ts =3D {0}; \
+		char _time_str[24] =3D ""; \
+		\
+		(void)clock_gettime(CLOCK_REALTIME, &ts); \
+		strftime(_time_str, sizeof(_time_str), "%Y-%m-%d %H:%M:%S", \
+			gmtime(&ts.tv_sec)); \
+		fprintf(stderr, "%5s %s.%03ld %16s:%-4d - " fmt "\n", \
+			#level, _time_str, ts.tv_nsec / 1000000L, __FILE__, __LINE__, \
+			##__VA_ARGS__); \
+	} while (0)
+
+static const struct timespec ts_100us =3D {0L, 100000L};
+static const struct timespec ts_10ms =3D {0L, 10000000L};
+static const struct timespec ts_100ms =3D {0L, 100000000L};
+static const struct timespec ts_1s =3D {1L, 0L};
+
+struct app_args {
+	volatile uint8_t is_running;
+	volatile size_t mem_free_cur;
+	volatile size_t mem_avail_cur;
+	char fpath_reg[PATH_MAX];
+	char fpath_fadv[PATH_MAX];
+	uint8_t file_tmp_disable;
+	size_t pagesize;
+	size_t io_buf_len;
+	size_t io_buf_pages;
+	uint8_t writer_init_disable;
+	uint8_t writer_disable;
+	uint8_t reader_disable;
+	size_t consume_len;
+};
+static struct app_args global_args =3D {0};
+
+struct thread_mem_allocator_args {
+	void *buf;
+	size_t buf_len;
+};
+
+static void *mem_allocator(void *arg)
+{
+	struct thread_mem_allocator_args *th_args =3D arg;
+	void *buf_tmp =3D NULL;
+	size_t i =3D 0;
+
+	LOG(INFO, "%s - Enter", __func__);
+
+	if (!th_args)
+		goto mem_allocator_1;
+
+	buf_tmp =3D calloc(global_args.pagesize, sizeof(uint8_t));
+	if (!buf_tmp) {
+		LOG(ERROR, "Failed to allocate memory");
+		goto mem_allocator_1;
+	}
+
+	for (i =3D 0; i < th_args->buf_len; i +=3D global_args.pagesize) {
+		if (!global_args.is_running)
+			break;
+
+		memset(buf_tmp, (uint8_t)random(), global_args.pagesize);
+		memcpy(th_args->buf + i, buf_tmp, MIN(th_args->buf_len - i,
+		       global_args.pagesize));
+	}
+
+	LOG(INFO, "Allocated %zu Bytes of memory",
+		th_args->buf_len);
+
+mem_allocator_1:
+
+	if (buf_tmp)
+		free(buf_tmp);
+
+	LOG(INFO, "%s - Exit ", __func__);
+	return NULL;
+}
+
+struct thread_args {
+	char fpath[PATH_MAX];
+	char fd_name[PATH_MAX];
+	uint8_t is_pinned;
+	int main_fd;
+	int writer_fd;
+	uint64_t writer_ops;
+	int reader_fd;
+	uint64_t reader_ops;
+};
+
+static void *initial_writer(void *arg)
+{
+	static const char fmt[] =3D "%.*s/fadvise_%s_XXXXXX";
+	struct thread_args *th_args =3D arg;
+	uint8_t *buf =3D NULL;
+	size_t  buf_pages =3D 1;
+	size_t i =3D 0;
+	int rc =3D 0;
+	int fd =3D -1;
+
+	snprintf(th_args->fd_name, sizeof(th_args->fd_name), fmt,
+		 (int)(sizeof(th_args->fpath) - sizeof(fmt) - 1),
+		 th_args->fpath, th_args->is_pinned ? "f" : "r");
+
+	fd =3D mkstemp(th_args->fd_name);
+	if (fd < 0) {
+		LOG(ERROR, "Failed in mkstemp(%s), error %d:%s\n",
+		    th_args->fd_name, errno, strerror(errno));
+		goto initial_writer_1;
+	}
+
+	rc =3D ftruncate(fd, global_args.io_buf_len);
+	if (rc !=3D 0) {
+		LOG(ERROR, "Failed in ftruncate(%s) failed, error %d:'%s'",
+		    th_args->fd_name, errno, strerror(errno));
+		goto initial_writer_1;
+	}
+
+	if (!global_args.writer_init_disable) {
+		buf =3D calloc(global_args.pagesize * buf_pages, sizeof(uint8_t));
+		if (!buf) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto initial_writer_1;
+		}
+
+		LOG(INFO, "Writing file=3D%s fd=3D%d",
+			th_args->fd_name, fd);
+		for (i =3D 0; i < global_args.io_buf_pages; i++) {
+			memset(buf, (uint8_t)random(), global_args.pagesize * buf_pages);
+			lseek(fd, i * global_args.pagesize * buf_pages, SEEK_SET);
+			write(fd, buf, global_args.pagesize * buf_pages);
+		}
+		fsync(fd);
+	}
+
+initial_writer_1:
+
+	if (buf)
+		free(buf);
+
+	if (fd >=3D 0)
+		close(fd);
+
+	return NULL;
+}
+
+static void *writer(void *arg)
+{
+	uint8_t *buf =3D NULL;
+	size_t  buf_pages =3D 1;
+	size_t buf_pos =3D 0;
+	uint8_t buf_value =3D 0;
+	struct thread_args *th_args =3D arg;
+
+	LOG(INFO, "%s - Enter", __func__);
+
+	if (!th_args)
+		goto writer_1;
+
+	buf =3D calloc(global_args.pagesize * buf_pages, sizeof(uint8_t));
+	if (!buf) {
+		LOG(ERROR, "Failed to allocate memory");
+		goto writer_1;
+	}
+
+	while (global_args.is_running) {
+		buf_value++;
+		memset(buf, buf_value, global_args.pagesize);
+		buf_pos =3D ((size_t)random() % (global_args.io_buf_pages - buf_pages)=
) *
+			  global_args.pagesize;
+		lseek(th_args->writer_fd, buf_pos, SEEK_SET);
+		write(th_args->writer_fd, buf, global_args.pagesize * buf_pages);
+		th_args->writer_ops++;
+		nanosleep(&ts_10ms, NULL);
+	}
+
+writer_1:
+
+	if (buf)
+		free(buf);
+
+	LOG(INFO, "%s - Exit ", __func__);
+	return NULL;
+}
+
+static void *reader(void *arg)
+{
+	struct thread_args *th_args =3D arg;
+	uint8_t *buf =3D NULL;
+	size_t  buf_pages =3D 1;
+	size_t buf_pos =3D 0;
+
+	LOG(INFO, "%s - Enter", __func__);
+
+	if (!th_args)
+		goto reader_1;
+
+	buf =3D calloc(global_args.pagesize * buf_pages, sizeof(uint8_t));
+	if (!buf) {
+		LOG(ERROR, "Failed to allocate memory");
+		goto reader_1;
+	}
+
+	while (global_args.is_running) {
+		buf_pos =3D ((size_t)random() % (global_args.io_buf_pages - buf_pages)=
) *
+			  global_args.pagesize;
+		lseek(th_args->reader_fd, buf_pos, SEEK_SET);
+		read(th_args->reader_fd, buf, global_args.pagesize * buf_pages);
+		th_args->reader_ops++;
+	}
+
+reader_1:
+
+	if (buf)
+		free(buf);
+
+	LOG(INFO, "%s - Exit ", __func__);
+	return NULL;
+}
+
+static void signal_handler(int signum)
+{
+	if (signum =3D=3D SIGINT || signum =3D=3D SIGPIPE || signum =3D=3D SIGT=
ERM) {
+		LOG(INFO, "%s - Signal %d received, preparing to exit...",
+		    __func__, signum);
+		global_args.is_running =3D UINT8_C(0);
+	}
+}
+
+static struct option opts[] =3D {
+	{"help",                   no_argument,       NULL, 0 },
+	{"num-threads",            required_argument, NULL, 0 },
+	{"io-buffer-size",         required_argument, NULL, 0 },
+	{"timeout_s",              required_argument, NULL, 0 },
+	{"fpath-reg",              required_argument, NULL, 0 },
+	{"fpath-fadv",             required_argument, NULL, 0 },
+	{"file-tmp-disable",       no_argument,       NULL, 0 },
+	{"writer-init-disable",    no_argument,       NULL, 0 },
+	{"writer-disable",         no_argument,       NULL, 0 },
+	{"reader-disable",         no_argument,       NULL, 0 },
+	{"consume",                required_argument, NULL, 0 },
+	{NULL,                     0,                 NULL, 0 }
+};
+
+static char *opts_str[] =3D {
+	"",
+	"(default: 1) Number of concurrent tests to run",
+	"(default: 2 * sysconf(_SC_PAGESIZE)) Size of IO buffer in bytes",
+	"(default: 1) Timeout in seconds",
+	"(default: current folder) Path to reg file",
+	"(default: current folder) Path to fadvise file",
+	"(default: enabled) Create tmp files in fpath-* and initialize them",
+	"(default: enabled) Disable initialization writer",
+	"(default: enabled) Disable writer",
+	"(default: enabled) Disable reader",
+	"(default: disabled) Allocate this set amount of memory",
+	"",
+};
+
+static void log_usage(char *exe_name)
+{
+	size_t i =3D 0;
+
+	fprintf(stderr, "Usage:\n");
+	fprintf(stderr, "  %s\n", exe_name);
+
+	for (i =3D 0 ; i < ARRAY_SIZE(opts) - 1; i++) {
+		fprintf(stderr, "    --%s%s - %s\n",
+			opts[i].name, opts[i].has_arg ? " <arg>" : "", opts_str[i]);
+	}
+}
+
+int main(int argc, char *argv[])
+{
+	struct rlimit rlim =3D {0};
+	int rc =3D 0;
+	size_t i =3D 0;
+	size_t num_threads =3D 1;
+	struct thread_mem_allocator_args *th_args_mem_allocator =3D NULL;
+	pthread_t *th_mem_allocator =3D NULL;
+	struct thread_args *th_args_reg =3D NULL;
+	pthread_t *th_initial_writers =3D NULL;
+	pthread_t *th_writers_reg =3D NULL;
+	pthread_t *th_readers_reg =3D NULL;
+	uint64_t writer_reg_ops_total =3D 0;
+	uint64_t reader_reg_ops_total =3D 0;
+	struct thread_args *th_args_fadv =3D NULL;
+	pthread_t *th_initial_writers_fadv =3D NULL;
+	pthread_t *th_writers_fadv =3D NULL;
+	pthread_t *th_readers_fadv =3D NULL;
+	uint64_t writer_fadv_ops_total =3D 0;
+	uint64_t reader_fadv_ops_total =3D 0;
+	unsigned long timeout_s =3D 0LU;
+	struct timespec ts_timeout =3D {0};
+	struct stat fd_stat =3D {0};
+	int fd_open_mode =3D O_RDWR;
+
+	srandom(time(NULL));
+
+	signal(SIGINT, signal_handler);
+	signal(SIGFPE, signal_handler);
+	signal(SIGTERM, signal_handler);
+
+	rc =3D getrlimit(RLIMIT_NOFILE, &rlim);
+	if (rc) {
+		LOG(ERROR, "getrlimit failed, error %d:'%s'",
+		    errno, strerror(errno));
+		goto main_1;
+	}
+	rlim.rlim_cur =3D rlim.rlim_max;
+	LOG(INFO, "Updating RLIMIT_NOFILE from %lu to %lu",
+	    rlim.rlim_cur, rlim.rlim_max);
+	rc =3D setrlimit(RLIMIT_NOFILE, &rlim);
+	if (rc) {
+		LOG(ERROR, "setrlimit failed, error %d:'%s'",
+		    errno, strerror(errno));
+		goto main_1;
+	}
+
+	global_args.is_running =3D UINT8_C(1);
+	global_args.pagesize =3D sysconf(_SC_PAGESIZE);
+	global_args.io_buf_len =3D 2 * global_args.pagesize;
+	strncpy(global_args.fpath_reg, ".",
+		sizeof(global_args.fpath_reg));
+	strncpy(global_args.fpath_fadv, ".",
+		sizeof(global_args.fpath_fadv));
+
+	optind =3D 0;
+	while (1) {
+		int idx =3D 0;
+
+		rc =3D getopt_long(argc, argv, "", opts, &idx);
+		if (rc =3D=3D -1)
+			break;
+
+		switch (rc) {
+		case 0:
+			switch (idx) {
+			case 0:
+				log_usage(argv[0]);
+				return 0;
+
+			case 1:
+				num_threads =3D strtoul(optarg, NULL, 10);
+				break;
+
+			case 2:
+				global_args.io_buf_len =3D strtoul(optarg, NULL, 10);
+				if (global_args.io_buf_len < global_args.pagesize)
+					global_args.io_buf_len =3D global_args.pagesize;
+				break;
+
+			case 3:
+				timeout_s =3D strtoul(optarg, NULL, 10);
+				break;
+
+			case 4:
+				strncpy(global_args.fpath_reg, optarg,
+					sizeof(global_args.fpath_reg) - strlen(optarg));
+				break;
+
+			case 5:
+				strncpy(global_args.fpath_fadv, optarg,
+					sizeof(global_args.fpath_fadv) - strlen(optarg));
+				break;
+
+			case 6:
+				global_args.file_tmp_disable =3D UINT8_C(1);
+				global_args.writer_disable =3D UINT8_C(1);
+				fd_open_mode =3D O_RDONLY;
+				break;
+
+			case 7:
+				global_args.writer_init_disable =3D UINT8_C(1);
+				break;
+
+			case 8:
+				global_args.writer_disable =3D UINT8_C(1);
+				fd_open_mode =3D O_RDONLY;
+				break;
+
+			case 9:
+				global_args.reader_disable =3D UINT8_C(1);
+				break;
+
+			case 10:
+				global_args.consume_len =3D strtoul(optarg, NULL, 10);
+				break;
+
+			default:
+				log_usage(argv[0]);
+				break;
+			}
+
+			break;
+
+		case '?':
+			log_usage(argv[0]);
+			goto main_1;
+
+		default:
+			log_usage(argv[0]);
+			goto main_1;
+		}
+	}
+
+	global_args.io_buf_pages =3D global_args.io_buf_len / global_args.pages=
ize;
+
+	LOG(INFO, "Setting pagesize=3D%zu",
+	    global_args.pagesize);
+
+	LOG(INFO, "Setting io_buf_len=3D%zu",
+	    global_args.io_buf_len);
+
+	LOG(INFO, "Setting io_buf_pages=3D%zu",
+	    global_args.io_buf_pages);
+
+	if (global_args.consume_len) {
+		th_args_mem_allocator =3D calloc(
+			num_threads, sizeof(struct thread_args));
+		if (!th_args_mem_allocator) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto main_1;
+		}
+		for (i =3D 0; i < num_threads; i++) {
+			th_args_mem_allocator[i].buf_len =3D global_args.consume_len / num_th=
reads;
+			th_args_mem_allocator[i].buf =3D
+				calloc(th_args_mem_allocator[i].buf_len, sizeof(uint8_t));
+			if (!th_args_mem_allocator[i].buf) {
+				LOG(ERROR, "Failed to allocate memory");
+				goto main_1;
+			}
+		}
+
+		th_mem_allocator =3D calloc(num_threads, sizeof(pthread_t));
+		if (!th_mem_allocator) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto main_1;
+		}
+
+		for (i =3D 0; i < num_threads; i++) {
+			rc =3D pthread_create(&th_mem_allocator[i],
+				NULL, mem_allocator, &th_args_mem_allocator[i]);
+			if (rc !=3D 0) {
+				LOG(ERROR, "Failed in pthread_create, error %d:'%s'",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+		}
+
+		if (clock_gettime(CLOCK_MONOTONIC, &ts_timeout) !=3D 0) {
+			LOG(ERROR, "clock_gettime() failed, error %d:'%s'",
+			    errno, strerror(errno));
+			goto main_1;
+		}
+		ts_timeout.tv_sec +=3D timeout_s + 601L;
+
+		for (i =3D 0; i < num_threads; i++) {
+			rc =3D pthread_clockjoin_np(th_mem_allocator[i], NULL,
+						  CLOCK_MONOTONIC, &ts_timeout);
+			if (rc !=3D 0) {
+				LOG(WARN, "pthread_clockjoin_np(%lu) failed, error %d:'%s'",
+				    th_mem_allocator[i], rc, strerror(rc));
+				pthread_cancel(th_mem_allocator[i]);
+			}
+		}
+	}
+
+	th_args_reg =3D calloc(num_threads, sizeof(struct thread_args));
+	if (!th_args_reg) {
+		LOG(ERROR, "Failed to allocate memory");
+		goto main_1;
+	}
+	for (i =3D 0; i < num_threads; i++) {
+		strncpy(th_args_reg[i].fpath,
+			global_args.fpath_reg,
+			sizeof(th_args_reg[i].fpath));
+		th_args_reg[i].main_fd =3D -1;
+		th_args_reg[i].writer_fd =3D -1;
+		th_args_reg[i].reader_fd =3D -1;
+	}
+
+	th_args_fadv =3D calloc(num_threads, sizeof(struct thread_args));
+	if (!th_args_fadv) {
+		LOG(ERROR, "Failed to allocate memory");
+		goto main_1;
+	}
+	for (i =3D 0; i < num_threads; i++) {
+		strncpy(th_args_fadv[i].fpath,
+			global_args.fpath_fadv,
+			sizeof(th_args_fadv[i].fpath));
+		th_args_fadv[i].main_fd =3D -1;
+		th_args_fadv[i].writer_fd =3D -1;
+		th_args_fadv[i].reader_fd =3D -1;
+		th_args_fadv[i].is_pinned =3D 1;
+	}
+
+	if (global_args.file_tmp_disable) {
+		for (i =3D 0; i < num_threads; i++) {
+			strncpy(th_args_reg[i].fd_name,
+				global_args.fpath_reg,
+				sizeof(th_args_reg[i].fd_name));
+			strncpy(th_args_fadv[i].fd_name,
+				global_args.fpath_fadv,
+				sizeof(th_args_fadv[i].fd_name));
+		}
+	} else {
+		th_initial_writers =3D calloc(num_threads, sizeof(pthread_t));
+		if (!th_initial_writers) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto main_1;
+		}
+
+		th_initial_writers_fadv =3D calloc(num_threads, sizeof(pthread_t));
+		if (!th_initial_writers_fadv) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto main_1;
+		}
+
+		for (i =3D 0; i < num_threads; i++) {
+			rc =3D pthread_create(&th_initial_writers[i],
+					    NULL, initial_writer, &th_args_reg[i]);
+			if (rc !=3D 0) {
+				LOG(ERROR, "Failed in pthread_create, error %d:'%s'",
+					errno, strerror(errno));
+				goto main_1;
+			}
+
+			rc =3D pthread_create(&th_initial_writers_fadv[i],
+				NULL, initial_writer, &th_args_fadv[i]);
+			if (rc !=3D 0) {
+				LOG(ERROR, "Failed in pthread_create, error %d:'%s'",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+		}
+
+		if (clock_gettime(CLOCK_MONOTONIC, &ts_timeout) !=3D 0) {
+			LOG(ERROR, "clock_gettime() failed, error %d:'%s'",
+			     errno, strerror(errno));
+			goto main_1;
+		}
+		ts_timeout.tv_sec +=3D timeout_s + 601L;
+
+		for (i =3D 0; i < num_threads; i++) {
+			rc =3D pthread_clockjoin_np(th_initial_writers[i], NULL,
+						  CLOCK_MONOTONIC, &ts_timeout);
+			if (rc !=3D 0) {
+				LOG(WARN, "pthread_clockjoin_np(%lu) failed, error %d:'%s'",
+				    th_initial_writers[i], rc, strerror(rc));
+				pthread_cancel(th_initial_writers[i]);
+			}
+
+			rc =3D pthread_clockjoin_np(th_initial_writers_fadv[i], NULL,
+						  CLOCK_MONOTONIC, &ts_timeout);
+			if (rc !=3D 0) {
+				LOG(WARN, "pthread_clockjoin_np(%lu) failed, error %d:'%s'",
+				    th_initial_writers_fadv[i], rc, strerror(rc));
+				pthread_cancel(th_initial_writers_fadv[i]);
+			}
+		}
+	}
+
+	for (i =3D 0; i < num_threads; i++) {
+		th_args_reg[i].main_fd =3D open(th_args_reg[i].fd_name,
+			fd_open_mode);
+		if (th_args_reg[i].main_fd < 0) {
+			LOG(ERROR, "Failed in open(%s), error %d:%s\n",
+			    th_args_reg[i].fd_name,
+			    errno, strerror(errno));
+			goto main_1;
+		}
+
+		th_args_fadv[i].main_fd =3D open(th_args_fadv[i].fd_name,
+			fd_open_mode);
+		if (th_args_fadv[i].main_fd < 0) {
+			LOG(ERROR, "Failed in open(%s), error %d:%s\n",
+			    th_args_fadv[i].fd_name,
+			    errno, strerror(errno));
+			goto main_1;
+		}
+	}
+
+	if (!global_args.writer_disable) {
+		th_writers_reg =3D calloc(num_threads, sizeof(pthread_t));
+		if (!th_writers_reg) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto main_1;
+		}
+
+		for (i =3D 0; i < num_threads; i++) {
+			th_args_reg[i].writer_fd =3D dup(th_args_reg[i].main_fd);
+			if (th_args_reg[i].writer_fd < 0) {
+				LOG(ERROR, "Failed in dup, error %d:%s\n",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+		}
+
+		th_writers_fadv =3D calloc(num_threads, sizeof(pthread_t));
+		if (!th_writers_fadv) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto main_1;
+		}
+
+		for (i =3D 0; i < num_threads; i++) {
+			th_args_fadv[i].writer_fd =3D dup(th_args_fadv[i].main_fd);
+			if (th_args_fadv[i].writer_fd < 0) {
+				LOG(ERROR, "Failed in dup, error %d:%s\n",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+
+			rc =3D posix_fadvise(th_args_fadv[i].writer_fd, 0,
+					   global_args.io_buf_len, POSIX_FADV_PIN);
+			if (rc)
+				LOG(ERROR, "Failed in posix_fadvise(%d), error %d:%s\n",
+				    th_args_fadv[i].writer_fd, errno, strerror(errno));
+		}
+	}
+
+	if (!global_args.writer_disable) {
+		for (i =3D 0; i < num_threads; i++) {
+			rc =3D pthread_create(&th_writers_reg[i], NULL,
+					    writer, &th_args_reg[i]);
+			if (rc !=3D 0) {
+				LOG(ERROR, "Failed in pthread_create, error %d:'%s'",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+
+			rc =3D pthread_create(&th_writers_fadv[i], NULL,
+					    writer, &th_args_fadv[i]);
+			if (rc !=3D 0) {
+				LOG(ERROR, "Failed in pthread_create, error %d:'%s'",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+		}
+
+		nanosleep(&ts_100us, NULL);
+	}
+
+	if (!global_args.reader_disable) {
+		th_readers_reg =3D calloc(num_threads, sizeof(pthread_t));
+		if (!th_readers_reg) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto main_1;
+		}
+
+		for (i =3D 0; i < num_threads; i++) {
+			th_args_reg[i].reader_fd =3D dup(th_args_reg[i].main_fd);
+			if (th_args_reg[i].reader_fd < 0) {
+				LOG(ERROR, "Failed in dup, error %d:%s\n",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+		}
+
+		th_readers_fadv =3D calloc(num_threads, sizeof(pthread_t));
+		if (!th_readers_fadv) {
+			LOG(ERROR, "Failed to allocate memory");
+			goto main_1;
+		}
+
+		for (i =3D 0; i < num_threads; i++) {
+			th_args_fadv[i].reader_fd =3D dup(th_args_fadv[i].main_fd);
+			if (th_args_fadv[i].reader_fd < 0) {
+				LOG(ERROR, "Failed in dup, error %d:%s\n",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+
+			rc =3D posix_fadvise(th_args_fadv[i].reader_fd, 0,
+					   global_args.io_buf_len, POSIX_FADV_PIN);
+			if (rc)
+				LOG(ERROR, "Failed in posix_fadvise(%d), error %d:%s\n",
+				    th_args_fadv[i].reader_fd, errno, strerror(errno));
+		}
+	}
+
+	if (!global_args.reader_disable) {
+		for (i =3D 0; i < num_threads; i++) {
+			rc =3D pthread_create(&th_readers_reg[i], NULL,
+					    reader, &th_args_reg[i]);
+			if (rc !=3D 0) {
+				LOG(ERROR, "Failed in pthread_create, error %d:'%s'",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+
+			rc =3D pthread_create(&th_readers_fadv[i], NULL,
+					    reader, &th_args_fadv[i]);
+			if (rc !=3D 0) {
+				LOG(ERROR, "Failed in pthread_create, error %d:'%s'",
+				    errno, strerror(errno));
+				goto main_1;
+			}
+		}
+
+		nanosleep(&ts_100us, NULL);
+	}
+
+	LOG(INFO, "The test is starting now");
+
+	if (clock_gettime(CLOCK_MONOTONIC, &ts_timeout) !=3D 0) {
+		LOG(ERROR, "clock_gettime() failed, error %d:'%s'",
+		    errno, strerror(errno));
+		goto main_1;
+	}
+	ts_timeout.tv_sec +=3D timeout_s + 1L;
+
+	while (global_args.is_running) {
+		long time_diff =3D 0L;
+		struct timespec ts_cur =3D {0};
+
+		if (clock_gettime(CLOCK_MONOTONIC, &ts_cur) !=3D 0) {
+			LOG(WARN, "clock_gettime() failed, error %d:'%s'",
+			    errno, strerror(errno));
+			continue;
+		}
+
+		time_diff =3D 1000000000L * (ts_timeout.tv_sec - ts_cur.tv_sec) +
+			    ts_timeout.tv_nsec - ts_cur.tv_nsec;
+
+		if (time_diff <=3D 0L) {
+			LOG(INFO, "The timeout period has elapsed");
+			break;
+		}
+	}
+
+main_1:
+
+	global_args.is_running =3D UINT8_C(0);
+
+	nanosleep(&ts_100us, NULL);
+
+	if (clock_gettime(CLOCK_MONOTONIC, &ts_timeout) !=3D 0) {
+		LOG(ERROR, "clock_gettime() failed, error %d:'%s'",
+		    errno, strerror(errno));
+		goto main_1;
+	}
+	ts_timeout.tv_sec +=3D timeout_s + 1L;
+
+	if (th_readers_reg) {
+		for (i =3D 0; i < num_threads; i++) {
+			if (th_readers_reg[i]) {
+				rc =3D pthread_clockjoin_np(th_readers_reg[i],
+							  NULL, CLOCK_MONOTONIC, &ts_timeout);
+				if (rc !=3D 0) {
+					LOG(WARN, "pthread_clockjoin_np(%lu) failed, error %d:'%s'",
+					    th_readers_reg[i], rc, strerror(rc));
+					pthread_cancel(th_readers_reg[i]);
+				}
+			}
+		}
+
+		free(th_readers_reg);
+	}
+
+	if (th_readers_fadv) {
+		for (i =3D 0; i < num_threads; i++) {
+			if (th_readers_fadv[i]) {
+				rc =3D pthread_clockjoin_np(th_readers_fadv[i],
+							  NULL, CLOCK_MONOTONIC, &ts_timeout);
+				if (rc !=3D 0) {
+					LOG(WARN, "pthread_clockjoin_np(%lu) failed, error %d:'%s'",
+					    th_readers_fadv[i], rc, strerror(rc));
+					pthread_cancel(th_readers_fadv[i]);
+				}
+			}
+		}
+
+		free(th_readers_fadv);
+	}
+
+	nanosleep(&ts_100us, NULL);
+
+	if (th_mem_allocator)
+		free(th_mem_allocator);
+
+	if (th_args_mem_allocator) {
+		for (i =3D 0; i < num_threads; i++) {
+			if (th_args_mem_allocator[i].buf)
+				free(th_args_mem_allocator[i].buf);
+		}
+
+		free(th_args_mem_allocator);
+	}
+
+	if (th_initial_writers)
+		free(th_initial_writers);
+
+	if (th_initial_writers_fadv)
+		free(th_initial_writers_fadv);
+
+	if (th_writers_reg) {
+		for (i =3D 0; i < num_threads; i++) {
+			if (th_writers_reg[i]) {
+				rc =3D pthread_clockjoin_np(th_writers_reg[i], NULL,
+							  CLOCK_MONOTONIC, &ts_timeout);
+				if (rc !=3D 0) {
+					LOG(WARN, "pthread_clockjoin_np(%lu) failed, error %d:'%s'",
+					    th_writers_reg[i], rc, strerror(rc));
+					pthread_cancel(th_writers_reg[i]);
+				}
+			}
+		}
+
+		free(th_writers_reg);
+	}
+
+	if (th_writers_fadv) {
+		for (i =3D 0; i < num_threads; i++) {
+			if (th_writers_fadv[i]) {
+				rc =3D pthread_clockjoin_np(th_writers_fadv[i], NULL,
+							  CLOCK_MONOTONIC, &ts_timeout);
+				if (rc !=3D 0) {
+					LOG(WARN, "pthread_clockjoin_np(%lu) failed, error %d:'%s'",
+					    th_writers_fadv[i], rc, strerror(rc));
+					pthread_cancel(th_writers_fadv[i]);
+				}
+			}
+		}
+
+		free(th_writers_fadv);
+	}
+
+	if (th_args_reg) {
+		for (i =3D 0; i < num_threads; i++) {
+			if (th_args_reg[i].main_fd >=3D 0)
+				close(th_args_reg[i].main_fd);
+
+			if (th_args_reg[i].writer_fd >=3D 0)
+				close(th_args_reg[i].writer_fd);
+
+			if (th_args_reg[i].reader_fd >=3D 0)
+				close(th_args_reg[i].reader_fd);
+
+			if (!global_args.file_tmp_disable) {
+				rc =3D stat(th_args_reg[i].fd_name, &fd_stat);
+				if (rc !=3D 0) {
+					LOG(WARN, "stat(%s) failed, error %d:'%s'",
+					    th_args_reg[i].fd_name, errno, strerror(errno));
+				}
+				LOG(INFO, "Deleting file=3D%s with size=3D%zu",
+				    th_args_reg[i].fd_name, fd_stat.st_size);
+				unlink(th_args_reg[i].fd_name);
+			}
+
+			writer_reg_ops_total +=3D th_args_reg[i].writer_ops;
+			reader_reg_ops_total +=3D th_args_reg[i].reader_ops;
+		}
+
+		free(th_args_reg);
+	}
+
+	if (th_args_fadv) {
+		for (i =3D 0; i < num_threads; i++) {
+			if (th_args_fadv[i].main_fd >=3D 0)
+				close(th_args_fadv[i].main_fd);
+
+			if (th_args_fadv[i].writer_fd >=3D 0) {
+				rc =3D posix_fadvise(th_args_fadv[i].writer_fd, 0,
+						   global_args.io_buf_len, POSIX_FADV_UNPIN);
+				if (rc)
+					LOG(ERROR, "Failed in posix_fadvise(%d), error %d:%s\n",
+					    th_args_fadv[i].writer_fd, errno, strerror(errno));
+
+				close(th_args_fadv[i].writer_fd);
+			}
+
+			if (th_args_fadv[i].reader_fd >=3D 0) {
+				rc =3D posix_fadvise(th_args_fadv[i].reader_fd, 0,
+						   global_args.io_buf_len, POSIX_FADV_UNPIN);
+				if (rc)
+					LOG(ERROR, "Failed in posix_fadvise(%d), error %d:%s\n",
+					    th_args_fadv[i].reader_fd, errno, strerror(errno));
+
+				close(th_args_fadv[i].reader_fd);
+			}
+
+			if (!global_args.file_tmp_disable) {
+				rc =3D stat(th_args_fadv[i].fd_name, &fd_stat);
+				if (rc !=3D 0) {
+					LOG(WARN, "stat(%s) failed, error %d:'%s'",
+					    th_args_fadv[i].fd_name, errno, strerror(errno));
+				}
+				LOG(INFO, "Deleting file=3D%s with size=3D%zu",
+				    th_args_fadv[i].fd_name, fd_stat.st_size);
+				unlink(th_args_fadv[i].fd_name);
+			}
+
+			writer_fadv_ops_total +=3D th_args_fadv[i].writer_ops;
+			reader_fadv_ops_total +=3D th_args_fadv[i].reader_ops;
+		}
+
+		free(th_args_fadv);
+	}
+
+	LOG(INFO, "regular  writer_ops=3D%12lu reader_ops=3D%12lu",
+	    writer_reg_ops_total, reader_reg_ops_total);
+	LOG(INFO, "fadv     writer_ops=3D%12lu reader_ops=3D%12lu",
+	    writer_fadv_ops_total, reader_fadv_ops_total);
+
+	if (!global_args.reader_disable)
+		assert(reader_fadv_ops_total > reader_reg_ops_total);
+
+	return 0;
+}
--=20
2.43.0


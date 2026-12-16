Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400840;
	b=IFSgPQyHluFlAFUvGsSJvAdkoQr7vlQxFTcEG9+RHRz43B38DDhSeo8Omf9t2+TpdleX
	 U3bZpaQBoS+E9HVP8xrLLry1lgghIy68FtlQ4qd87TJec28qEAVLTgYXp21ZI2UGraC0o
	 4ue/SN+JASx2Sf/3My1mO4Di8q2wMVdJyzc5lx6khK71c2xxf15jC34lulHe6bWXWKEtR
	 LcpVQms0YrrTU9hacCUoGXVOdnYSfzs+GScupKRNtnYqRui/t29xPp7lyWt7N2psadwyu
	 FVBK/20zUtm/RAfg97wK6Yh7k1IM43sjaiDXqgDxjq+lDdaMYiSN38y0CR+vxRcOX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WNLTZqFNhFkKCIJAjVqD3U/Mr0MwbiY5Bcfi4MqZ9ik=;
	b=jkM/zJfkFOYgc2RA1JZ7fjj3b/WZiZBKi6VP2plLMiq0WOfPikWLIZITp/CVYtBEEztF
	 QU+mnhoMTzZCuvZfcpJq4MIrwc6SDvRc23jWnz7oZVJlgKtyBNKG/Vj8OWsXuKvctoQPw
	 uIVq5RJSZ6pylLEGugLyKzp7IyCcCiigpmBu8wOl8JBeSs+6/sRih/oRjcURW0aASzQr/
	 +Ehpp0cH0HBboz+26dzLsr9wOvSwpf4ajvR9F2/KOvR60OoC1hN2KLqSo8SQrIChfEs1t
	 HSe8rinU5sjpQGYl1c1YWQTqZhE6k4eKC7uYygLbMJcDFqX6exaIaKRwFsiqRrtBMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hrc9px+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882AE60A3807;
	Wed, 16 Dec 2026 06:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hrc9px+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1AC91F01576;
	Wed, 16 Dec 2026 06:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400840;
	bh=WNLTZqFNhFkKCIJAjVqD3U/Mr0MwbiY5Bcfi4MqZ9ik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hrc9px+a6GV7koC7SEcYT2ntdoI27hNYnlnpeuAECtevZwOaeypPZWGVTpT2rtece
	 ghTyG+HF1XZAgDZGhKIKM34x2dZavbT/9B7KzfH8mTEcWVzspHrTp1J5Ba0F3ySqDW
	 aT3+RxyRUT2+Dca/R9FwGc8p+cKCGd44xw1zraO0o2zHadVmS99ZLJ3Ho6tclUP+XG
	 Dm8AYVGJ0D8/+3WCiRUoNvVLeODz08KUzoDwSSE58C3ghwf+fH5sZf26/LS0ttrRGE
	 d40hcaF4qR1dUTaKKuolcvofIWEWe5l48qr9P5Y4GSSWee1blpf27Uv38RcV4r2f9B
	 OXPX6GFaoI2cA==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v5 14/29] perf dso: Pass binary type to dso__data_get_fd()
Date: Tue, 15 Dec 2026 22:00:15 -0800
Message-ID: <20261216060030.1035826-15-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_get_fd() instead of
assuming dso__find_binary_type(dso), and update existing callers.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/dso-data.c        |  2 +-
 tools/perf/util/dso.c              | 33 ++++++++++++++----------------
 tools/perf/util/dso.h              |  3 ++-
 tools/perf/util/unwind-libunwind.c |  6 +++---
 4 files changed, 21 insertions(+), 23 deletions(-)

diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index edcecc73235e615c..ad0fb5a904c36fa5 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -108,7 +108,7 @@ static int dso__data_fd(struct dso *dso, struct machine *machine)
 {
 	int fd = -1;
 
-	if (dso__data_get_fd(dso, machine, &fd))
+	if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd))
 		dso__data_put_fd(dso);
 
 	return fd;
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 328d84a7c47a725d..ce63a90317c9a2dd 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1127,8 +1127,19 @@ bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
 	return open;
 }
 
-static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
-			       enum dso_binary_type type, int *fd)
+/**
+ * dso__data_get_fd - Get dso's data file descriptor
+ * @dso: dso object
+ * @machine: machine object
+ * @type: binary type of DSO data file
+ * @fd: pointer to store file descriptor
+ *
+ * External interface to find dso's file for @type, open it and
+ * returns file descriptor.  It should be paired with
+ * dso__data_put_fd() if it returns true.
+ */
+bool dso__data_get_fd(struct dso *dso, struct machine *machine,
+		      enum dso_binary_type type, int *fd)
 	__cond_acquires(true, &dso__data_open_lock)
 {
 	struct dso_data_entry *entry;
@@ -1157,20 +1168,6 @@ static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
 	return false;
 }
 
-/**
- * dso__data_get_fd - Get dso's data file descriptor
- * @dso: dso object
- * @machine: machine object
- *
- * External interface to find dso's file, open it and
- * returns file descriptor.  It should be paired with
- * dso__data_put_fd() if it returns non-negative value.
- */
-bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
-{
-	return __dso__data_get_fd(dso, machine, dso__find_binary_type(dso), fd);
-}
-
 void dso__data_put_fd(struct dso *dso __maybe_unused)
 {
 	mutex_unlock(&dso__data_open_lock);
@@ -1860,7 +1857,7 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
 		return EM_NONE;
 	}
 
-	if (__dso__data_get_fd(dso, machine, dbt, &fd)) {
+	if (dso__data_get_fd(dso, machine, dbt, &fd)) {
 		e_machine = dso__read_e_machine_endian(dso, fd, e_flags, is_big_endian);
 		dso__data_put_fd(dso);
 	} else if (e_flags) {
@@ -2372,7 +2369,7 @@ enum dso_type dso__type(struct dso *dso, struct machine *machine)
 	int fd = -1;
 	enum dso_type type = DSO__TYPE_UNKNOWN;
 
-	if (dso__data_get_fd(dso, machine, &fd)) {
+	if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd)) {
 		type = dso__type_fd(fd);
 		dso__data_put_fd(dso);
 	}
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 9824649796617b65..dce71154b9ef01d9 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -940,7 +940,8 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
 */
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
 	__must_not_hold(&dso__data_open_lock);
-bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
+bool dso__data_get_fd(struct dso *dso, struct machine *machine,
+		      enum dso_binary_type type, int *fd)
 	__cond_acquires(true, &dso__data_open_lock);
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-libunwind.c
index 6052383e862b7c9d..35de6b5780f6f8af 100644
--- a/tools/perf/util/unwind-libunwind.c
+++ b/tools/perf/util/unwind-libunwind.c
@@ -245,7 +245,7 @@ static int read_unwind_spec_eh_frame(struct dso *dso, struct unwind_info *ui,
 	int ret, fd;
 
 	if (dso__data(dso)->eh_frame_hdr_offset == 0) {
-		if (!dso__data_get_fd(dso, ui->machine, &fd))
+		if (!dso__data_get_fd(dso, ui->machine, dso__find_binary_type(dso), &fd))
 			return -EINVAL;
 
 		/* Check the .eh_frame section for unwinding info */
@@ -295,7 +295,7 @@ static int read_unwind_spec_debug_frame(struct dso *dso,
 	 *    has to be pointed by symsrc_filename
 	 */
 	if (ofs == 0) {
-		if (dso__data_get_fd(dso, machine, &fd)) {
+		if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd)) {
 			ofs = elf_section_offset(fd, ".debug_frame");
 			dso__data_put_fd(dso);
 		}
@@ -442,7 +442,7 @@ int __libunwind__find_proc_info(void *as, uint64_t ip, void *pi, int need_unwind
 		const char *symfile;
 		struct libarch_unwind__dyn_info di = {};
 
-		if (dso__data_get_fd(dso, ui->machine, &fd)) {
+		if (dso__data_get_fd(dso, ui->machine, dso__find_binary_type(dso), &fd)) {
 			if (elf_is_exec(fd, dso__name(dso)))
 				base = 0;
 			dso__data_put_fd(dso);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


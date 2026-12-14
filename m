Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206683;
	b=DU7Ejnstc8AeVnMWcrkj7FvAd8/T8dLJtmBmPCeMboK1piekEqyFvfkJQBv8bx5Iu06n
	 gx9stBYO+VKdL71P1h7W+ZYTjauaJoTaafx2Xy/+DgCxW+2r/oc34/UXQe+D7VGtZiLMF
	 vtTcrKve6vWtCu5makSVuHpzUKoXjibdnCmo6SynqKoZuui6K/e6doq1YxT547oXjbedu
	 wridLUeKfGgIJHcAx56huu90ZsOLs65ZXunwJlaC3Yas5ZThpGpV0vn6Szd5j6O6nCxzh
	 VpJotb7o4o58US6wgmD5mS4QvoXNhi0GcVsDQUPRJyDc9I8JczUIQiADjFcsqdg634Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9/4EYr5ZDskAmNANB+agXu1/D0hUDq/2okPZ32AsxBE=;
	b=p9VoX4EJLarLJL+QTbEanwNFATBBegKhutjo0dY7seupZd5+8yMeDvw5VYXtgbJ+H3B/
	 Jj39ZCS//bjhetK5ykbIgS+XcWbmF4T2vjLfG7JVCwx/r7Qi/UG6Ml2yo8WzbPmPEk3Ky
	 Qj9VGO/UcPCoth1Wky/D/pDwTw06D24jPZtWhTkQesCAD6D3+Ffwg2miA9b6X+HrnSazb
	 YsNuLKlgam/gn8jfPxRM75NsvbzEAqD0ooQ7w+DigE9N/1DfjOTP/nxCn3nquJYgcn725
	 ReRqj8bvaR4Jh5fBIQTxZyxYaR08oDd9noJGOrsndoHwwKQ0bFXSr+6NcxgjGB8DNHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cc++Vds4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA33606A6BD;
	Mon, 14 Dec 2026 00:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cc++Vds4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC7441F0156A;
	Mon, 14 Dec 2026 00:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206682;
	bh=9/4EYr5ZDskAmNANB+agXu1/D0hUDq/2okPZ32AsxBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cc++Vds40xVUTO7qHuoi+q6Q2cYYLppGfU8Xat/bNJSaTuPdvEiyUNdbV6PMSw5y9
	 3boh1FTJRyWuyhgOaXuFowi4jh9EPhrT/Qab+V6/eBZXjiHFL7kfc7Q8SyXercDcMs
	 luZJhwFxWgGZQGafdTKx2mFjTXxA3Cu7Coh9DBrcB/2B4qHbhq9yMpsWuOfSvScnM8
	 g3Uk2BAJurBH9uz01DmZpVHHXBUg3A8uoXa6dej+BX79tuAmI941d2RSwp53DSat8n
	 +4v+b2PSrsM2uCtyJAVJ7qJbX8wJ+pFBcolXq+sxqddpNiRLEQkfbP+DjPnD34cHIs
	 khq5F29h4nMZA==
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
Subject: [PATCH v4 12/26] perf dso: Pass binary type to dso__data_get_fd()
Date: Sun, 13 Dec 2026 16:04:06 -0800
Message-ID: <20261214000421.407395-13-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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
index 44a569f224639e1a..b69ea90179de9d3f 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1128,8 +1128,19 @@ enum dso_data_status dso__data_status(struct dso *dso,
 	return status;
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
@@ -1162,20 +1173,6 @@ static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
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
@@ -1861,7 +1858,7 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
 		return EM_NONE;
 	}
 
-	if (__dso__data_get_fd(dso, machine, dbt, &fd)) {
+	if (dso__data_get_fd(dso, machine, dbt, &fd)) {
 		e_machine = dso__read_e_machine_endian(dso, fd, e_flags, is_big_endian);
 		dso__data_put_fd(dso);
 	} else if (e_flags) {
@@ -2373,7 +2370,7 @@ enum dso_type dso__type(struct dso *dso, struct machine *machine)
 	int fd = -1;
 	enum dso_type type = DSO__TYPE_UNKNOWN;
 
-	if (dso__data_get_fd(dso, machine, &fd)) {
+	if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd)) {
 		type = dso__type_fd(fd);
 		dso__data_put_fd(dso);
 	}
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index a812914f4855c769..585328a555d9c79c 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -937,7 +937,8 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
  * TODO
 */
 bool dso__data_is_open(struct dso *dso, enum dso_binary_type type);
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
2.56.1.987.g2ec0ab4260-goog


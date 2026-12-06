Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597258;
	b=nIEc+ratS+fNcND13HcE2uFBuzk1SbRTb2BJMOJZaYQsqNE3xis+tHSbIzRezAdABn2r
	 NnNWIdtnqbuLXKSUGP02llDoBRigMqHXkXGg/9hhm7/G15HCmAPTQjCSyNIlqAb9Rmplh
	 veFnQx04VPI1m7qGRU0YBlY10OH8Ol/1XiXIiKTDDItvoHzX8WA45TR8zKY3bC1Sbgmwh
	 nbKDCqI5x9UYDTwVqr0SoVf0ILXeK3kT33cmyFLu+UE+kcLZTiIfN7Ip9y+AF2eLMXxVM
	 K+Idu1YMCX0yW4/Esbj528vFSdMxJhKpokxLr58vk4LUkfw4XjLIwFAbbkS4Bw49kiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4ebP8NRlXFTzMCWmpiCQ4vpvuAnBxATFe0f3BZhSyao=;
	b=lXpc/0+XF2dgYnVlF5vvThpwCWSuIYo7A+E8ui548HsIfQ9vIYF04OIXZsLhrTkfN4Gq
	 0Eey99h7zgpIMjDOriiMjawex81Db7jSzAEK58FXlyWE7znsQthdaH0R/t24TvZpEpI3V
	 hlRf7Bp5Pdsx3EMeCy8sdJEwOSuEqPoAywg3dcbW/3F2Q9+MC99fJ7G0jO5x7Fb7kLL2v
	 ep1pyVr0DPpespF8lk2iJ7PThoWK8hh4ehfHEhrpCMZ/YteftHUJderOIHmAl70bXbgFA
	 7gs2EmIor95Wv+nB6f9HwMlYuiEFnwe65U61UjRKRHKvwCH6sjEZ2ZlwrCEmh9eKBLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIf70Ac4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBAB606A31F;
	Sun,  6 Dec 2026 22:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIf70Ac4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5C91F00AD5;
	Sun,  6 Dec 2026 22:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597258;
	bh=4ebP8NRlXFTzMCWmpiCQ4vpvuAnBxATFe0f3BZhSyao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hIf70Ac4S8ffA0Mf9xKS9AeFLKtAzkqxkB3PGaIR9215OgVSg4cd/yxE4dZwp2JuG
	 xzrRn6raCgJLJnO3ZdkJlVOVzJzrrJtwAiqaITDUmZv8OubxGWgGMoCEMxZ4TNlp4b
	 5UYTzGDaSVH0RyzKK5ZinSYa+jYXsEuAeypWQpspEFdTaUb8bklINuqKq9FTDUFiCw
	 ZH7+d871Iq9SqVPNlxVqMz1MhzlJEfs8MpCcI7qVzy1QYCHGAx29vz0NTYYq96orBd
	 C6V+9YZdQFVtmUX/C+QC/az1MSLj9Stp/67cqGQaDxOHfB7iAIt5D+WqY0mXyXcfDR
	 hKtt9w5pb0nXA==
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
Subject: [PATCH v1 11/21] perf dso: Pass binary type to dso__data_read_offset()
Date: Sun,  6 Dec 2026 14:47:21 -0800
Message-ID: <20261206224731.3306351-12-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_read_offset() instead
of assuming dso__find_binary_type(dso), and update existing callers to
pass or reuse the resolved binary type.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/builtin-script.c        |  2 +-
 tools/perf/tests/code-reading.c    |  1 +
 tools/perf/tests/dso-data.c        | 14 +++++++++-----
 tools/perf/tests/namespaces.c      |  3 ++-
 tools/perf/util/cs-etm.c           |  2 +-
 tools/perf/util/disasm.c           |  7 ++++---
 tools/perf/util/dlfilter.c         |  4 +++-
 tools/perf/util/dso.c              |  7 +++++--
 tools/perf/util/dso.h              |  1 +
 tools/perf/util/intel-pt.c         | 11 +++++++----
 tools/perf/util/thread.c           |  2 +-
 tools/perf/util/unwind-libunwind.c |  3 ++-
 12 files changed, 37 insertions(+), 20 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index fffe3f8642500aa7..385218f065a4d097 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -1231,7 +1231,7 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
 	map__load(al.map);
 
 	offset = map__map_ip(al.map, start);
-	len = dso__data_read_offset(dso, machine, offset, (u8 *)buffer,
+	len = dso__data_read_offset(dso, machine, type, offset, (u8 *)buffer,
 				    end - start + MAXINSN);
 
 	*is64bit = dso__is_64_bit(dso);
diff --git a/tools/perf/tests/code-reading.c b/tools/perf/tests/code-reading.c
index 7b80c4ab691687b7..3dabc0b77d05e506 100644
--- a/tools/perf/tests/code-reading.c
+++ b/tools/perf/tests/code-reading.c
@@ -445,6 +445,7 @@ static int read_object_code(u64 addr, size_t len, u8 cpumode,
 
 	/* Read the object code using perf */
 	ret_len = dso__data_read_offset(dso, maps__machine(thread__maps(thread)),
+					dso__find_binary_type(dso),
 					al.addr, buf1, len);
 	if (ret_len != len) {
 		pr_debug("dso__data_read_offset failed\n");
diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index ad0fb5a904c36fa5..5f1f379abc144255 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -155,8 +155,9 @@ static int test__dso_data(struct test_suite *test __maybe_unused, int subtest __
 		u8 buf[10];
 
 		memset(buf, 0, 10);
-		size = dso__data_read_offset(dso, &machine, data->offset,
-				     buf, 10);
+		size = dso__data_read_offset(dso, &machine,
+					     dso__find_binary_type(dso),
+					     data->offset, buf, 10);
 
 		TEST_ASSERT_VAL("Wrong size", size == data->size);
 		TEST_ASSERT_VAL("Wrong data", !memcmp(buf, data->data, 10));
@@ -174,8 +175,9 @@ static int test__dso_data(struct test_suite *test __maybe_unused, int subtest __
 		/* First iteration to fill caches, second one to read them. */
 		for (c = 0; c < 2; c++) {
 			memset(buf, 0, TEST_FILE_SIZE);
-			size = dso__data_read_offset(dso, &machine, 10,
-						     buf, TEST_FILE_SIZE);
+			size = dso__data_read_offset(dso, &machine,
+						     dso__find_binary_type(dso),
+						     10, buf, TEST_FILE_SIZE);
 
 			TEST_ASSERT_VAL("Wrong size",
 				size == (TEST_FILE_SIZE - 10));
@@ -291,7 +293,9 @@ static int test__dso_data_cache(struct test_suite *test __maybe_unused, int subt
 			u8 buf[BUFSIZE];
 			ssize_t n;
 
-			n = dso__data_read_offset(dso, &machine, 0, buf, BUFSIZE);
+			n = dso__data_read_offset(dso, &machine,
+						  dso__find_binary_type(dso),
+						  0, buf, BUFSIZE);
 			TEST_ASSERT_VAL("failed to read dso", n == BUFSIZE);
 		}
 	}
diff --git a/tools/perf/tests/namespaces.c b/tools/perf/tests/namespaces.c
index 48ad2f836b361f03..63feb661366f3e92 100644
--- a/tools/perf/tests/namespaces.c
+++ b/tools/perf/tests/namespaces.c
@@ -1004,7 +1004,8 @@ static int run_mountns_and_chroot_tests(void)
 	dso__set_binary_type(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
 	dso__set_bintype_searched(dso);
 #endif
-	if (dso__data_read_offset(dso, &machine, 0, magic, sizeof(magic)) != sizeof(magic) ||
+	if (dso__data_read_offset(dso, &machine, dso__find_binary_type(dso),
+				  0, magic, sizeof(magic)) != sizeof(magic) ||
 	    memcmp(magic, "\x7f" "ELF", 4) != 0) {
 		pr_debug("failed to read ELF header from binary inside mountns\n");
 		dso__data_close(dso);
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index ad5880c9315dd964..3ae69ae1833d8f80 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1208,7 +1208,7 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 	map__load(al.map);
 
 	len = dso__data_read_offset(dso, maps__machine(thread__maps(thread)),
-				    offset, buffer, size);
+				    type, offset, buffer, size);
 
 	if (len <= 0) {
 		ui__warning_once("CS ETM Trace: Missing DSO. Use 'perf archive' or debuginfod to export data from the traced system.\n"
diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 724e819f93201b74..11ef130f808431fb 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -1215,7 +1215,8 @@ int symbol__strerror_disassemble(struct map_symbol *ms, int errnum, char *buf, s
 }
 
 static int symbol__disassemble_raw(char *filename, struct symbol *sym,
-					struct annotate_args *args)
+				   enum dso_binary_type dbt,
+				   struct annotate_args *args)
 {
 	struct annotation *notes = symbol__annotation(sym);
 	struct map *map = args->ms->map;
@@ -1240,7 +1241,7 @@ static int symbol__disassemble_raw(char *filename, struct symbol *sym,
 	if (buf == NULL)
 		goto err;
 
-	count = dso__data_read_offset(dso, NULL, sym->start, buf, len);
+	count = dso__data_read_offset(dso, NULL, dbt, sym->start, buf, len);
 
 	line = (u32 *)buf;
 
@@ -1586,7 +1587,7 @@ int symbol__disassemble(struct symbol *sym, struct annotate_args *args)
 		extern const char *sort_order;
 
 		if (sort_order && !strstr(sort_order, "sym")) {
-			err = symbol__disassemble_raw(symfs_filename, sym, args);
+			err = symbol__disassemble_raw(symfs_filename, sym, dbt, args);
 			if (err == 0)
 				goto out_remove_tmp;
 
diff --git a/tools/perf/util/dlfilter.c b/tools/perf/util/dlfilter.c
index 7e179d1d84d78358..c702b28377ec7f0e 100644
--- a/tools/perf/util/dlfilter.c
+++ b/tools/perf/util/dlfilter.c
@@ -285,12 +285,14 @@ static struct perf_event_attr *dlfilter__attr(void *ctx)
 
 static __s32 code_read(__u64 ip, struct map *map, struct machine *machine, void *buf, __u32 len)
 {
+	struct dso *dso = map__dso(map);
 	u64 offset = map__map_ip(map, ip);
 
 	if (ip + len >= map__end(map))
 		len = map__end(map) - ip;
 
-	return dso__data_read_offset(map__dso(map), machine, offset, buf, len);
+	return dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+				     offset, buf, len);
 }
 
 static __s32 dlfilter__object_code(void *ctx, __u64 ip, void *buf, __u32 len)
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index d5c38c4304b795ce..2cc3a50d21916435 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1603,6 +1603,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
  * dso__data_read_offset - Read data from dso file offset
  * @dso: dso object
  * @machine: machine object
+ * @type: binary type of DSO data file
  * @offset: file offset
  * @data: buffer to store data
  * @size: size of the @data buffer
@@ -1611,9 +1612,10 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
  * dso data file and use cached_read to get the data.
  */
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
+			      enum dso_binary_type type,
 			      u64 offset, u8 *data, ssize_t size)
 {
-	return data_read_write_offset(dso, machine, dso__find_binary_type(dso),
+	return data_read_write_offset(dso, machine, type,
 				      offset, data, size, true);
 }
 
@@ -1777,7 +1779,8 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
 {
 	u64 offset = map__map_ip(map, addr);
 
-	return dso__data_read_offset(dso, machine, offset, data, size);
+	return dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+				     offset, data, size);
 }
 
 /**
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 0f8b15366ed70561..1fefcfcbd3bec90d 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -945,6 +945,7 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 siz
 off_t dso__data_size(struct dso *dso, struct machine *machine,
 		     enum dso_binary_type type);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
+			      enum dso_binary_type type,
 			      u64 offset, u8 *data, ssize_t size);
 uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, uint32_t *e_flags,
 				    bool *is_big_endian);
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index dbe7374e7da051b5..16f105244549018a 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -731,12 +731,14 @@ static inline bool intel_pt_jmp_16(struct intel_pt_insn *intel_pt_insn)
 #define PTWRITE_MAGIC		"\x0f\x0bperf,ptwrite  "
 #define PTWRITE_MAGIC_LEN	16
 
-static bool intel_pt_emulated_ptwrite(struct dso *dso, struct machine *machine, u64 offset)
+static bool intel_pt_emulated_ptwrite(struct dso *dso, struct machine *machine,
+				      enum dso_binary_type type, u64 offset)
 {
 	unsigned char buf[PTWRITE_MAGIC_LEN];
 	ssize_t len;
 
-	len = dso__data_read_offset(dso, machine, offset, buf, PTWRITE_MAGIC_LEN);
+	len = dso__data_read_offset(dso, machine, type,
+				    offset, buf, PTWRITE_MAGIC_LEN);
 	if (len == PTWRITE_MAGIC_LEN && !memcmp(buf, PTWRITE_MAGIC, PTWRITE_MAGIC_LEN)) {
 		intel_pt_log("Emulated ptwrite signature found\n");
 		return true;
@@ -862,7 +864,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 		x86_64 = dso__is_64_bit(dso);
 
 		while (1) {
-			len = dso__data_read_offset(dso, machine,
+			len = dso__data_read_offset(dso, machine, type,
 						    offset, buf,
 						    INTEL_PT_INSN_BUF_SZ);
 			if (len <= 0) {
@@ -891,7 +893,8 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 					goto out;
 				/* Check for emulated ptwrite */
 				offs = offset + intel_pt_insn->length;
-				eptw = intel_pt_emulated_ptwrite(dso, machine, offs);
+				eptw = intel_pt_emulated_ptwrite(dso, machine,
+								 type, offs);
 				intel_pt_insn->emulated_ptwrite = eptw;
 				goto out;
 			}
diff --git a/tools/perf/util/thread.c b/tools/perf/util/thread.c
index ed2424878dc02c9f..ad47f83092aabd93 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -703,7 +703,7 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 
 	addr_location__exit(&al);
 
-	return dso__data_read_offset(dso, machine, offset, buf, len);
+	return dso__data_read_offset(dso, machine, type, offset, buf, len);
 }
 
 void thread__free_stitch_list(struct thread *thread)
diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-libunwind.c
index 35de6b5780f6f8af..ed1a5c89ff707fc4 100644
--- a/tools/perf/util/unwind-libunwind.c
+++ b/tools/perf/util/unwind-libunwind.c
@@ -181,7 +181,8 @@ static int unwind_spec_ehframe(struct dso *dso, struct machine *machine,
 	u8 *end = (u8 *) &hdr.data;
 	ssize_t r;
 
-	r = dso__data_read_offset(dso, machine, offset, (u8 *) &hdr, sizeof(hdr));
+	r = dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+				  offset, (u8 *) &hdr, sizeof(hdr));
 	if (r != sizeof(hdr))
 		return -EINVAL;
 
-- 
2.56.1.987.g2ec0ab4260-goog


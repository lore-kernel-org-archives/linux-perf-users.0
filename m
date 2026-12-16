Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455048;
	b=XrNpLu3kHyQQuluODs0LWv+NIQBPms4qgb6xai3mpUiv/w9GWBZ64sot2WHeC/nNqz5b
	 KGMOpG244cbZx/O8xoXdkHwVHu+/N+ZEpyqKb2whOrkW5yqE7qTzMJhXfyMiYg30hMg1i
	 VF6ZOnQNSsNU8BPP5YXxT8y5Wqy0tZOg0c7Jr0PP1bwLqd2FBaWzr2goYKEd8n1Iz8YtJ
	 OvxKsPmXT7zlxTqb1D08nPCvucRavbGC6hJBjDdPB+LDTD34qjG7Jgekb8tJt1emASZlw
	 uFXyOfdB9/6xf1Rnu035DrguQy057cghTTr1U4ZMPGENVZrAc10CTN8zCdZZ9NlTh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6rrCTA7Tep740FSy6Cm6rSFL5ffHMMWQlCTKZKlm3YU=;
	b=L2noZ/JsEy4utvB9en4bzVTacTFSgo7/+gVm36laEl8DvlEwSCFA17MOukVjrRGF0IMv
	 ZRfw0c7oNbiDbJJhEpc7w9L+eng7iWKTxGVyzUXBiIvdlcaVdbPxXBGTtZnqhgC1PzZAn
	 bIeyjoOxSsWQqBqnR1/M7OLrKbQnSYcKn5j8uYMFdY/PYa06Kk1c+RErJsbxKyW4+KBME
	 ljgJx4C8zLQ1fu0Q6ZjDp1Y9mZali2gODl6BUNZeJPDlO9jc2y8MTj4VXyOtRs7IM0v41
	 P/VaXd9v6QU9paPmtf5YQlxW6APID5T7R018cvoD5OW0mKeH+gJvvQF3t7jh8WGgxEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqWezHwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F08606D4B3;
	Wed, 16 Dec 2026 21:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqWezHwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E701F0180C;
	Wed, 16 Dec 2026 21:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455048;
	bh=6rrCTA7Tep740FSy6Cm6rSFL5ffHMMWQlCTKZKlm3YU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eqWezHwTn/BZralzQUjHLIfdi36qcxGQRqsDMwAhXH2/01+A3Wtaa0ogvonUot3AC
	 5Ux9ENx4U08/S4FxXWBZqXKvo9DPbpea2czyNmeDrymEvTUoIzb965tlhRNtf6m7jQ
	 9X1z9r/PxMO5hmWFoe2bkzzdPpw0MAEbBjaWSxNcvJQ/ewTeuz2eiaI9MXmVEi/hMe
	 IBRf0ptH2gnubQiUy/QcTEBbR3x0us7sroRmfLyI0qxGmP02PmAmOz6EEeKt4jYkvJ
	 PXyKrz6ehc12RfP7n6YLYSRxiQTIbuyYcoa3/K7c92/UnUetv0xzxjWC5lEkfAYtEM
	 MUoCmCJxWLGTA==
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
Subject: [PATCH v7 16/29] perf dso: Pass binary type to dso__data_read_offset()
Date: Wed, 16 Dec 2026 13:03:44 -0800
Message-ID: <20261216210357.1287996-17-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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
resolve and pass the binary type (after map__load() where applicable).

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/builtin-script.c        |  4 ++--
 tools/perf/tests/code-reading.c    |  1 +
 tools/perf/tests/dso-data.c        | 14 +++++++++-----
 tools/perf/tests/namespaces.c      |  3 ++-
 tools/perf/util/cs-etm.c           |  3 ++-
 tools/perf/util/disasm.c           |  7 ++++---
 tools/perf/util/dlfilter.c         |  4 +++-
 tools/perf/util/dso.c              |  7 +++++--
 tools/perf/util/dso.h              |  1 +
 tools/perf/util/intel-pt.c         | 13 +++++++++----
 tools/perf/util/thread.c           |  3 ++-
 tools/perf/util/unwind-libunwind.c |  3 ++-
 12 files changed, 42 insertions(+), 21 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 0cb78630fe2e1d59..6877a0621216a85b 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -1229,8 +1229,8 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
 	map__load(al.map);
 
 	offset = map__map_ip(al.map, start);
-	len = dso__data_read_offset(dso, machine, offset, (u8 *)buffer,
-				    end - start + MAXINSN);
+	len = dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+				    offset, (u8 *)buffer, end - start + MAXINSN);
 
 	*is64bit = dso__is_64_bit(dso);
 	if (len <= 0)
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
index ebe69e107777236b..1b95f895c73a9bd2 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1206,7 +1206,8 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 	map__load(al.map);
 
 	len = dso__data_read_offset(dso, maps__machine(thread__maps(thread)),
-				    offset, buffer, size);
+				    dso__find_binary_type(dso), offset,
+				    buffer, size);
 
 	if (len <= 0) {
 		ui__warning_once("CS ETM Trace: Missing DSO. Use 'perf archive' or debuginfod to export data from the traced system.\n"
diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 4d780c4889db831d..1c2114391722d8ed 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -1263,7 +1263,8 @@ int symbol__strerror_disassemble(struct map_symbol *ms, int errnum, char *buf, s
 }
 
 static int symbol__disassemble_raw(char *filename, struct symbol *sym,
-					struct annotate_args *args)
+				   enum dso_binary_type dbt,
+				   struct annotate_args *args)
 {
 	struct annotation *notes = symbol__annotation(sym);
 	struct map *map = args->ms->map;
@@ -1288,7 +1289,7 @@ static int symbol__disassemble_raw(char *filename, struct symbol *sym,
 	if (buf == NULL)
 		goto err;
 
-	count = dso__data_read_offset(dso, NULL, sym->start, buf, len);
+	count = dso__data_read_offset(dso, NULL, dbt, sym->start, buf, len);
 
 	line = (u32 *)buf;
 
@@ -1634,7 +1635,7 @@ int symbol__disassemble(struct symbol *sym, struct annotate_args *args)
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
index 546999993b057d28..868a840ea7c6137b 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1716,6 +1716,7 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
  * dso__data_read_offset - Read data from dso file offset
  * @dso: dso object
  * @machine: machine object
+ * @type: binary type of DSO data file
  * @offset: file offset
  * @data: buffer to store data
  * @size: size of the @data buffer
@@ -1724,9 +1725,10 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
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
 
@@ -1890,7 +1892,8 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
 {
 	u64 offset = map__map_ip(map, addr);
 
-	return dso__data_read_offset(dso, machine, offset, data, size);
+	return dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+				     offset, data, size);
 }
 
 /**
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 011b2d80b5239d34..770a245c049dc573 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -950,6 +950,7 @@ int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size
 off_t dso__data_size(struct dso *dso, struct machine *machine,
 		     enum dso_binary_type type);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
+			      enum dso_binary_type type,
 			      u64 offset, u8 *data, ssize_t size);
 uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, uint32_t *e_flags,
 				    bool *is_big_endian);
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 3791ce5ec23dc464..a7da72f79563786f 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -730,12 +730,14 @@ static inline bool intel_pt_jmp_16(struct intel_pt_insn *intel_pt_insn)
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
@@ -810,6 +812,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 
 	while (1) {
 		struct dso *dso;
+		enum dso_binary_type type;
 
 		if (!thread__find_map(thread, cpumode, *ip, &al) || !map__dso(al.map)) {
 			if (al.map)
@@ -856,10 +859,11 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 		/* Load maps to ensure dso->is_64_bit has been updated */
 		map__load(al.map);
 
+		type = dso__find_binary_type(dso);
 		x86_64 = dso__is_64_bit(dso);
 
 		while (1) {
-			len = dso__data_read_offset(dso, machine,
+			len = dso__data_read_offset(dso, machine, type,
 						    offset, buf,
 						    INTEL_PT_INSN_BUF_SZ);
 			if (len <= 0) {
@@ -888,7 +892,8 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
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
index c7f9999bddd3158f..43544ccdc0204c2c 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -697,7 +697,8 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 	if (is64bit)
 		*is64bit = dso__is_64_bit(dso);
 
-	ret = dso__data_read_offset(dso, machine, offset, buf, len);
+	ret = dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+				    offset, buf, len);
 	addr_location__exit(&al);
 
 	return ret;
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
2.98.0.rc1.278.g4ba0cf19fe-goog


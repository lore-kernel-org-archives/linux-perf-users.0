Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549435;
	b=MQQRskxChe9rP4QyZBKlQE8kuR4sIx5k/HZa6E2SjLiZJ7JtJ59WsJGddGQ0Gl+26bmm
	 fJ2CYsu1S0YGFunCPtPnCBqlxExEUzKipQpgi/k1hFmTUEkkNJ2wDzwhYn4b3s+DhHHPf
	 dfLeX7e7uJ9bvk9CgvPat16uwe+laqPdfDSxSRxDG5hx1zmeuTvGDQ0iCC2W0QaNkOWDk
	 RSkDPeSyZDg1DsON8O4+F316qUgaJv0ib0PNh9hWC23ATg7UzWFNhN8wREutv7pt/r6fQ
	 DE5c7DruVvahAlLT90iLXlI7oc+FhPN+oDUbGkTQu9VeiPiT3tHcINq8fReC+f+OL9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+QKsZcsn6JnrzEjuHisfW29OqPLtu85A3+5S+/eYuzg=;
	b=a1+km5ifyV0mvIR7/NAAB5WXDwb9WBxlGW0UooaxN+5SMa/B79qa7FEK6V6HBdlGXuyl
	 oJ+JTFB1MKKoS8vxvNOsfmVif+DhQvQvYLnqvD2CmjXwc0Jr6WoxVv7VBx8ohWK9bf88e
	 w1X740sZCVmGHrWUEYs8HXkaIR/Vtm0Cfnsup918Vr8/mWV9AY72VAEw4zvsHEMjjrR1e
	 FJWYSshyumIAH5Xp9/mCSUPrqyroxBP0qCBzVmUsn+MCrXm351K+rl/WqwKSChXzZl3S1
	 hk7qzWnSwMBfecHjNZZZEVt01AUeuIYCV3J3949PqfHE8vw1zTFAfoGpV/YN6OyPcKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a51Z8AjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C5C606A688;
	Thu, 17 Dec 2026 23:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a51Z8AjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461DD1F00AEA;
	Thu, 17 Dec 2026 23:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549434;
	bh=+QKsZcsn6JnrzEjuHisfW29OqPLtu85A3+5S+/eYuzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a51Z8AjMv+qLzLbTQo7PKYxJQmLbN22zHGaZvpozrSIfKvWEx+2JiNRtAKDI5tjcg
	 6a7N08Mf0x0Q5zsmw6sf+rOiWZKMEY4FfuCi04A+cuIfC57X4GLTn4FxHHqfpsBzlA
	 2cJX6pqohEZNdEX6oALrfq7NjedPrdBOdXFeM2AhPm941Yx+ahYOd85AVZTMCnEh4W
	 zfh8+cCbYk6taG21fJwI1f0nRlZsurmVwg3Mi2DCJn/Lqozf3RJ8f/3vC27buEiltw
	 tcdx+4lpSdSDL5ecqqKFAoKqH48fQwcfMoxU6KpC8e3qKGtLMJ34mBSPzKOYouchE7
	 t1go/cNdNVZQw==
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
Subject: [PATCH v8 10/19] perf dso: Reuse resolved binary_type in unwind and intel-pt
Date: Thu, 17 Dec 2026 15:16:54 -0800
Message-ID: <20261217231703.1736290-11-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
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

In __libunwind__find_proc_info(), resolve binary_type once via
dso__find_binary_type() and pass it to read_unwind_spec_eh_frame(),
unwind_spec_ehframe(), and read_unwind_spec_debug_frame() instead of
calling dso__find_binary_type() repeatedly.

In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
and dso__find_binary_type() have resolved binary_type, so read
dso__binary_type() directly instead of re-checking
dso__bintype_searched() via dso__find_binary_type().

Also add kernel-doc comments for dso__find_binary_type() and
dso__binary_type() clarifying the legacy "binary" terminology.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.h              | 19 +++++++++++++++++++
 tools/perf/util/intel-pt.c         |  3 ++-
 tools/perf/util/unwind-libunwind.c | 27 +++++++++++++++++----------
 3 files changed, 38 insertions(+), 11 deletions(-)

diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 7fd51e44704ef50f..99b0926ff91ed71f 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -1001,8 +1001,27 @@ struct dso *machine__findnew_kernel(struct machine *machine, const char *name,
 size_t dso__fprintf_symbols_by_name(struct dso *dso, FILE *fp);
 size_t dso__fprintf(struct dso *dso, FILE *fp);
 
+/**
+ * dso__find_binary_type - Resolve and cache the primary backing-file type
+ * @dso: dso object
+ *
+ * Here "binary" is legacy naming for @dso's primary runtime/object file (e.g.,
+ * executable, shared library, vmlinux, kcore, kallsyms, or BPF prog info), as
+ * distinct from separate symtab_type and dbginfo_type backing files.
+ *
+ * Return: The resolved &enum dso_binary_type, or %DSO_BINARY_TYPE__NOT_FOUND.
+ */
 enum dso_binary_type dso__find_binary_type(struct dso *dso);
 
+/**
+ * dso__binary_type - Return the cached primary backing-file type
+ * @dso: dso object
+ *
+ * Returns the cached value without searching; callers that may run before
+ * @dso's binary type has been resolved should use dso__find_binary_type().
+ *
+ * Return: The cached &enum dso_binary_type (initially %DSO_BINARY_TYPE__NOT_FOUND).
+ */
 static inline enum dso_binary_type dso__binary_type(const struct dso *dso)
 {
 	return __atomic_load_n(&RC_CHK_ACCESS(dso)->binary_type, __ATOMIC_RELAXED);
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index a7da72f79563786f..44ab9eb7e489b960 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct dso *dso,
 {
 	off_t size;
 
-	size = dso__data_size(dso, machine, dso__find_binary_type(dso));
+	/* intel_pt_cache_add() runs after map__load() and dso__find_binary_type(). */
+	size = dso__data_size(dso, machine, dso__binary_type(dso));
 	size /= intel_pt_cache_divisor();
 	if (size < 1000)
 		return 10;
diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-libunwind.c
index e936414d69053b6d..0ae53efab1d80f45 100644
--- a/tools/perf/util/unwind-libunwind.c
+++ b/tools/perf/util/unwind-libunwind.c
@@ -150,7 +150,8 @@ static u64 elf_base_address(int fd)
 }
 
 static int unwind_spec_ehframe(struct dso *dso, struct machine *machine,
-			       u64 offset, u64 *table_data_offset, u64 *fde_count)
+			       enum dso_binary_type type, u64 offset,
+			       u64 *table_data_offset, u64 *fde_count)
 {
 	struct eh_frame_hdr {
 		unsigned char version;
@@ -181,7 +182,7 @@ static int unwind_spec_ehframe(struct dso *dso, struct machine *machine,
 	u8 *end = (u8 *) &hdr.data;
 	ssize_t r;
 
-	r = dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+	r = dso__data_read_offset(dso, machine, type,
 				  offset, (u8 *) &hdr, sizeof(hdr));
 	if (r != sizeof(hdr))
 		return -EINVAL;
@@ -236,6 +237,7 @@ static int elf_section_address_and_offset(int fd, const char *name, u64 *address
 }
 
 static int read_unwind_spec_eh_frame(struct dso *dso, struct unwind_info *ui,
+				     enum dso_binary_type type,
 				     u64 *table_data, u64 *segbase,
 				     u64 *fde_count)
 {
@@ -246,7 +248,7 @@ static int read_unwind_spec_eh_frame(struct dso *dso, struct unwind_info *ui,
 	int ret, fd;
 
 	if (dso__data(dso)->eh_frame_hdr_offset == 0) {
-		if (!dso__data_get_fd(dso, ui->machine, dso__find_binary_type(dso), &fd))
+		if (!dso__data_get_fd(dso, ui->machine, type, &fd))
 			return -EINVAL;
 
 		/* Check the .eh_frame section for unwinding info */
@@ -264,8 +266,9 @@ static int read_unwind_spec_eh_frame(struct dso *dso, struct unwind_info *ui,
 	args.base_addr -= dso__data(dso)->elf_base_addr;
 	/* Address of .eh_frame_hdr */
 	*segbase = args.base_addr + dso__data(dso)->eh_frame_hdr_addr;
-	ret = unwind_spec_ehframe(dso, ui->machine, dso__data(dso)->eh_frame_hdr_offset,
-				   table_data, fde_count);
+	ret = unwind_spec_ehframe(dso, ui->machine, type,
+				  dso__data(dso)->eh_frame_hdr_offset,
+				  table_data, fde_count);
 	if (ret)
 		return ret;
 	/* binary_search_table offset plus .eh_frame_hdr address */
@@ -284,7 +287,8 @@ static u64 elf_section_offset(int fd, const char *name)
 }
 
 static int read_unwind_spec_debug_frame(struct dso *dso,
-					struct machine *machine, u64 *offset)
+					struct machine *machine,
+					enum dso_binary_type type, u64 *offset)
 {
 	int fd;
 	u64 ofs = dso__data(dso)->debug_frame_offset;
@@ -296,7 +300,7 @@ static int read_unwind_spec_debug_frame(struct dso *dso,
 	 *    has to be pointed by symsrc_filename
 	 */
 	if (ofs == 0) {
-		if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd)) {
+		if (dso__data_get_fd(dso, machine, type, &fd)) {
 			ofs = elf_section_offset(fd, ".debug_frame");
 			dso__data_put_fd(dso);
 		}
@@ -402,6 +406,7 @@ int __libunwind__find_proc_info(void *as, uint64_t ip, void *pi, int need_unwind
 	struct unwind_info *ui = arg;
 	struct map *map;
 	struct dso *dso;
+	enum dso_binary_type type;
 	u64 table_data, segbase, fde_count;
 	int ret = -EINVAL;
 
@@ -417,8 +422,10 @@ int __libunwind__find_proc_info(void *as, uint64_t ip, void *pi, int need_unwind
 
 	pr_debug3("unwind: find_proc_info dso %s\n", dso__name(dso));
 
+	type = dso__find_binary_type(dso);
+
 	/* Check the .eh_frame section for unwinding info */
-	if (!read_unwind_spec_eh_frame(dso, ui, &table_data, &segbase, &fde_count)) {
+	if (!read_unwind_spec_eh_frame(dso, ui, type, &table_data, &segbase, &fde_count)) {
 		struct table_entry {
 			u32 start_ip_offset;
 			u32 fde_offset;
@@ -436,14 +443,14 @@ int __libunwind__find_proc_info(void *as, uint64_t ip, void *pi, int need_unwind
 	}
 
 	/* Check the .debug_frame section for unwinding info */
-	if (ret < 0 && !read_unwind_spec_debug_frame(dso, ui->machine, &segbase)) {
+	if (ret < 0 && !read_unwind_spec_debug_frame(dso, ui->machine, type, &segbase)) {
 		int fd;
 		u64 start = map__start(map);
 		u64 base = start;
 		const char *symfile;
 		struct libarch_unwind__dyn_info di = {};
 
-		if (dso__data_get_fd(dso, ui->machine, dso__find_binary_type(dso), &fd)) {
+		if (dso__data_get_fd(dso, ui->machine, type, &fd)) {
 			if (elf_is_exec(fd, dso__name(dso)))
 				base = 0;
 			dso__data_put_fd(dso);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


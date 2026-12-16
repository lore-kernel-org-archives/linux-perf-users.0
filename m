Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400843;
	b=vvGK4oBDWXzJJJl86/XlWRfSBTqIln0SSXvwtJlVRYk99U/bLm44UStIMhGitovqCc/8
	 zVzTpvxIZMUSy/3Y7MwoaK4Pja99ADttzkH7NWduxwnlp4jxQh/ZSh18mQHboZg4YayRB
	 djIPcgufPhNHGLRYLV5K4yCfdBIWxhZVr4xQxrwrApbRkV/NEfqmShV4cV0KIT0g2fsBG
	 ycPE3MDvA3Pzo7WAJJdNW48+yninFMP6hPqDckmfMoy2p4ffgS7I5+B4aoueqXjeC6zx+
	 BXuwxubksXvlszfqaaEYzeEE5epXovz4GItddd1D4NEZUB5w7Iy+drtbK76tnh7sqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wcYgtCu/OnXv7Cr+5pIZXzxwSc4ceYt7gn4HZVwl8OA=;
	b=Lx9djURSHfrVEEBJno6bjgHH+wl9JW5woCS6zS+SRvDbtv36jK2++JZNSIphVE1g4O00
	 T7dmp29pdZh2gTk5fXpV+6kSOGxZ6U7b/l5xm+D/4jcpD2B5owwi2zyq9seVIvlgHftw2
	 W0clYoUHFeAi/ekAgi8Xd5E+IlFi/FdWhxtRKMY6EO2HFvYC1bNjjOV6CmVBfwlUVXpu6
	 pINw0geurQwX6bb3SdTSXLL0YloVnid1L2UZkp1JFN+khxGheT5OeTfs8IwnovHcqYWBA
	 bkX+IaYaphjIbLLk25YSgzhxgNccDWC3wQvEDVUtFNtdz/TJbzS5/2vCzUCrTwYZRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfPcWK2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE04606A695;
	Wed, 16 Dec 2026 06:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfPcWK2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73651F01808;
	Wed, 16 Dec 2026 06:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400843;
	bh=wcYgtCu/OnXv7Cr+5pIZXzxwSc4ceYt7gn4HZVwl8OA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BfPcWK2Y4MC6h37apti383R704yd0PjfADkpzgq4ABwlVYrXQ/Ow/fk2KhIMghqgy
	 v7SVqDRf/vRberxh6KMu4Zm4Bhxhrkj8ywBwkwhXIH0ekiYoWM0mzVBy3MipStTj1Q
	 fqitNL+Fe46lfNsuJ7T9XEJI2zk/ZLd9kAa5iRyxRhI6L7/yqdbkQ01MNaS1rBDeAR
	 zzXlhgeQVtm7IUZFmNDdRSV3CN2gR01XZiFb44OBwt5n8i5odQoX8V7sKMU5XpgJAF
	 R7eCE3DCm+DISwFkIPKfZipjyf/i14jnAX5eoxHBq5KZF3MZ9jV0KU+AtlGtscyXq+
	 04IPs2aFQJWmg==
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
Subject: [PATCH v5 20/29] perf dso: Reuse resolved binary_type in unwind and intel-pt
Date: Tue, 15 Dec 2026 22:00:21 -0800
Message-ID: <20261216060030.1035826-21-namhyung@kernel.org>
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

In __libunwind__find_proc_info(), resolve binary_type once via
dso__find_binary_type() and pass it to read_unwind_spec_eh_frame(),
unwind_spec_ehframe(), and read_unwind_spec_debug_frame() instead of
calling dso__find_binary_type() repeatedly.

In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
and dso__find_binary_type() have resolved binary_type, so read
dso__binary_type() directly instead of re-checking
dso__bintype_searched() via dso__find_binary_type().

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/intel-pt.c         |  3 ++-
 tools/perf/util/unwind-libunwind.c | 27 +++++++++++++++++----------
 2 files changed, 19 insertions(+), 11 deletions(-)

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
2.98.0.rc1.278.g4ba0cf19fe-goog


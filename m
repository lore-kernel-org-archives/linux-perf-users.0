Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443513;
	b=25q5K9FJ79Xe7c9/iARK2fO/WgCwZpFoWgl5bJMkvI4xrbJdi9jmGJRDGb4lxEZnl5xs
	 Z/RgZTPNDCtaMuh82PGHh8/5Iq/ZX5WzjXc2ntWgApgAm+WYMhIVinI41XxJx4TkDjVcd
	 yX21X8jRqza4Y8hyT/HPLJvzizt+2kxqJa4MF2xueCriqPjeMLUrhhGUpQfd9YSrKo138
	 9vBIDs41ogNFWIJzf5PwdvBUKfJdDg1/tY03yV2WxTsl8MQW+GWSFFYwsc3Rm0SO706cC
	 H/RLbnj0CU5zaUfdStBxl0axPVOtHGOKD1jIRb0zaw36HTLw7Z0rToOZglR3yqjwuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wcYgtCu/OnXv7Cr+5pIZXzxwSc4ceYt7gn4HZVwl8OA=;
	b=oX5XjTyGzgSmINjd19LKJTJpcDiZprbUapxDccEKHNpanC9j8F3VRkf7PX/vpQSqSI6p
	 0bDo4aAjzi1Xb/QRzLGNfHUh7R8jYMDqP4ZnuSNiTNwA6xxtxMDUUHXxszFZ//GqI7D+E
	 pWJkHUbQ1HWJyh9wItmsvI1hTXKnsZ290JBf131hm1VdwVlHUCU5V3RP48Bg1WFNIDayb
	 BjoUQF1ImBVxdIFkndJZUooA/mHntrih1kLi9bp0gsxr7A+F0+WZq5fL+eUaEnJPXH/C1
	 3tcEz5bpIP68VWhKXM3P+m3HpMZFSCMEheLp5lGdtcmvAI8PHgvL1hxfZ37WPY64XGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuLjwALZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707D8606A32F;
	Wed, 16 Dec 2026 17:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuLjwALZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F2C1F0157A;
	Wed, 16 Dec 2026 17:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443513;
	bh=wcYgtCu/OnXv7Cr+5pIZXzxwSc4ceYt7gn4HZVwl8OA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HuLjwALZQ5sEzNQxlS7SriSXZDaTfDgH7ZRrNfMkvNBZtdqyPlKc3H5WsrpJ+h+ul
	 WAWy+trR30VOehkfmas7Gp056xcamtBiR3kA+L3mQwMjXpmC2e7WCS1ELyitMz+ZzA
	 Bvxzr9u9B/KgxEEWO7IrM0IGEdZPekxNgqDPDfv4K7DdnGRDbGbjcaryHDjFdZbSaK
	 nQn10TMRl0MXb5ousiZo/yswY6mAxgRR7mKYGHKGY4UlYK9E9VZYftkPJh7M3UAVVp
	 MgeQV6AsdpNp9apEOBRZOOoFO9U3R2e9iqDVpcEQWN9lJrG0v6GSjwYGV8eZBzbaBe
	 medmqXWFL4fig==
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
Subject: [PATCH v6 20/29] perf dso: Reuse resolved binary_type in unwind and intel-pt
Date: Wed, 16 Dec 2026 09:51:31 -0800
Message-ID: <20261216175141.1175133-21-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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


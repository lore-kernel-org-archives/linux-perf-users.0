Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597261;
	b=uxg/Up1TcdZ7CliHMTUzMdg/jc0Q5Qc9TtOxmw2j0zGjQO5popJGjHYlv7Wy+R6GK6oW
	 GU5f5rzSHRQZeORSTJ+qSPelIai5tYdEb1IyRiwb6ukzCFaRMby2Zd7yFHzX7exTTIZ1Q
	 3uQqc4Ib1XJLv2A8Jk/5xvM9HmgaiFynPbB8BnzXs8VbqeyfGQastXYkG1c8yrQh0ykef
	 Yaq+ZDBt+unmOhcqDFJclYfD2vWdBTuBxx+jhjh9cXfMNVz4QJDiUc7uP4OJ/+G56jEyL
	 3ZyhyH6qYQJ+2ttGO6Qz3XVReoYtulSE9TvrFyCzjO/V/mb/bmn40vh5JbnikU/6QTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mB02tq+XLncYNcQYdD1kwQx361lvTaIrS5ckuhNFEBo=;
	b=rf5LcL8hlhLsW/A/Yy54T345NlHkpwdzMbXMuR6X4UO63LwgPTBxt7o6DvV1DWj0+FQS
	 EwNaL/3EuBYxoRoPXqPzgTfstO+l4ExW1qK2qX/vPxXu9BYxWhQBRQ1ihXGkVFQP0Y3HX
	 T6ziAuzVM7EyzeUUPwZLq6swUD0Qu1IJC2bSjEkGQ7UC7DDcX3W3/Sjbuyv2oO5Y6JDKU
	 y/z+Fn9gvNCEXPYx3mkSzOwr4VCFVVbLZZ9akIRpvHuc6aAoVS+hDWaDPT/0jeb0O4DPX
	 bh45y3EKVVgKuwvaNdbUl75ohftrYBFiD/UjuCp6xLDk2PUudGe+NZGde+/MLT4ZV5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTTxmQXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A39B60A263E;
	Sun,  6 Dec 2026 22:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTTxmQXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB36B1F00A07;
	Sun,  6 Dec 2026 22:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597261;
	bh=mB02tq+XLncYNcQYdD1kwQx361lvTaIrS5ckuhNFEBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iTTxmQXwnNxWtDozj2n1EAy4HYpv4aaO33Yca7SYphG0rPz47emBmQINO7OsoHqLy
	 QUoaRHcCx3zcSE5qciSqUoWaHkRHDzet0M0vYz9JMV442V0kCY75NUZfkr5wqMfWJc
	 2TM2XsZIST4sACq1R81e8pocdXQNgvk3UDgh5ucXW6hgbSBMZ9Tmvl6xIFirEEuNRM
	 4FK8arXAN95cuHEl5HpwGaKHRr0SeODCi3+8DlgGpMI2y5FmoMAngDKC+WuRnmqRzw
	 X5wDMTEkXRe6PSAkb7l+c5BoNQbHrGtDcwvuyB+kxOIPRr4vZMtzomeewY6NPib1uS
	 tWz0/NkIfsszA==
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
Subject: [PATCH v1 15/21] perf dso: Reuse resolved binary_type in unwind and intel-pt
Date: Sun,  6 Dec 2026 14:47:25 -0800
Message-ID: <20261206224731.3306351-16-namhyung@kernel.org>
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

Call dso__find_binary_type() once at the top of
__libunwind__find_proc_info() and use dso__binary_type(dso) in its
unwind spec helpers, and use dso__binary_type(dso) in
intel_pt_cache_size() where intel_pt_walk_next_insn() has already
resolved it.

Once the binary type has been resolved, using dso__binary_type() avoids
the overhead of dso__find_binary_type(), since dso__binary_type() is
lockless whereas dso__find_binary_type() acquires dso__data_open_lock
and dso__lock(dso).

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/intel-pt.c         |  3 ++-
 tools/perf/util/unwind-libunwind.c | 15 +++++++++++----
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 16f105244549018a..870920e5cc6c63eb 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct dso *dso,
 {
 	off_t size;
 
-	size = dso__data_size(dso, machine, dso__find_binary_type(dso));
+	/* intel_pt_walk_next_insn() already called dso__find_binary_type(). */
+	size = dso__data_size(dso, machine, dso__binary_type(dso));
 	size /= intel_pt_cache_divisor();
 	if (size < 1000)
 		return 10;
diff --git a/tools/perf/util/unwind-libunwind.c b/tools/perf/util/unwind-libunwind.c
index e936414d69053b6d..40a534a277b2caca 100644
--- a/tools/perf/util/unwind-libunwind.c
+++ b/tools/perf/util/unwind-libunwind.c
@@ -181,7 +181,8 @@ static int unwind_spec_ehframe(struct dso *dso, struct machine *machine,
 	u8 *end = (u8 *) &hdr.data;
 	ssize_t r;
 
-	r = dso__data_read_offset(dso, machine, dso__find_binary_type(dso),
+	/* __libunwind__find_proc_info() already resolved binary_type. */
+	r = dso__data_read_offset(dso, machine, dso__binary_type(dso),
 				  offset, (u8 *) &hdr, sizeof(hdr));
 	if (r != sizeof(hdr))
 		return -EINVAL;
@@ -246,7 +247,8 @@ static int read_unwind_spec_eh_frame(struct dso *dso, struct unwind_info *ui,
 	int ret, fd;
 
 	if (dso__data(dso)->eh_frame_hdr_offset == 0) {
-		if (!dso__data_get_fd(dso, ui->machine, dso__find_binary_type(dso), &fd))
+		/* __libunwind__find_proc_info() already resolved binary_type. */
+		if (!dso__data_get_fd(dso, ui->machine, dso__binary_type(dso), &fd))
 			return -EINVAL;
 
 		/* Check the .eh_frame section for unwinding info */
@@ -296,7 +298,8 @@ static int read_unwind_spec_debug_frame(struct dso *dso,
 	 *    has to be pointed by symsrc_filename
 	 */
 	if (ofs == 0) {
-		if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd)) {
+		/* __libunwind__find_proc_info() already resolved binary_type. */
+		if (dso__data_get_fd(dso, machine, dso__binary_type(dso), &fd)) {
 			ofs = elf_section_offset(fd, ".debug_frame");
 			dso__data_put_fd(dso);
 		}
@@ -402,6 +405,7 @@ int __libunwind__find_proc_info(void *as, uint64_t ip, void *pi, int need_unwind
 	struct unwind_info *ui = arg;
 	struct map *map;
 	struct dso *dso;
+	enum dso_binary_type type;
 	u64 table_data, segbase, fde_count;
 	int ret = -EINVAL;
 
@@ -417,6 +421,9 @@ int __libunwind__find_proc_info(void *as, uint64_t ip, void *pi, int need_unwind
 
 	pr_debug3("unwind: find_proc_info dso %s\n", dso__name(dso));
 
+	/* Resolve binary_type once for unwind spec and frame helpers. */
+	type = dso__find_binary_type(dso);
+
 	/* Check the .eh_frame section for unwinding info */
 	if (!read_unwind_spec_eh_frame(dso, ui, &table_data, &segbase, &fde_count)) {
 		struct table_entry {
@@ -443,7 +450,7 @@ int __libunwind__find_proc_info(void *as, uint64_t ip, void *pi, int need_unwind
 		const char *symfile;
 		struct libarch_unwind__dyn_info di = {};
 
-		if (dso__data_get_fd(dso, ui->machine, dso__find_binary_type(dso), &fd)) {
+		if (dso__data_get_fd(dso, ui->machine, type, &fd)) {
 			if (elf_is_exec(fd, dso__name(dso)))
 				base = 0;
 			dso__data_put_fd(dso);
-- 
2.56.1.987.g2ec0ab4260-goog


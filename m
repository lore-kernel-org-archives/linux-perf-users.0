Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888978;
	b=A0lZ4Jk5jmuIV3ulrMH0ouhLifImjICfweqK9s2EbNKPpc3YyLezfdw2UuoflYLes5iL
	 e/3eO4u2f9dUu3ZhPPOr/ixEEQX8aU94TxpmlhZZWEZmFCda/yQ4Z8beDG/qtXXXtJ6v0
	 9QO79MfSa9ykD2qV+EPVcMo57UJ7oRXY8ubAmcyRjLGjh51sERXO4GrxhB0TAcbZQKDaJ
	 Io15cl5DCSgokhStxTgqm7TyebpYDJCVA2Iz+4G4FSTBCN6k6YbrpD+ym7r2MbWYz2yPB
	 lOqEe9ZUpOztzPe1FniPfqSFSDkoO+t32Ba86YqbqJkOF79Adk/hWT+Q1mL9Is+VjsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vvTmT4CVp+oewmH3B50ejsV7XVTyIxeociZjtaJqwM8=;
	b=uUdByxwHV8EzfndlnvWIH1lVczn986HlMlTcWm7u+NrIdNY5bcQlHy9D+8YvUEBbVmrV
	 9Ds38LHhZJClUiSmp5bsQ4GAoAYiwx/GHtb9wOQUvwnUQiSXBm5P58tFZu8r3Vo50cP6j
	 kDCwktSy/cavae7mwUlEgTA6mo0x2I8bB7P+qhstgLggbUcnHUacfW33gp3jornAUk7pV
	 za1EokAvFpgMzy7vSj+2CoAsnPsL6VhBLmB/LMK7WlLSS47cs45XEemXfSXLBH+p+S6nA
	 qLeFDHX6b+djLQRnZuZFIzVCgeIma+/Hl6mFKS7kipoN92SWOtbrHFDjCWFtqqCUu5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5H25LbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD49F60A5BEB;
	Thu, 10 Dec 2026 07:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5H25LbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DDBC1F00ADB;
	Thu, 10 Dec 2026 07:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888978;
	bh=vvTmT4CVp+oewmH3B50ejsV7XVTyIxeociZjtaJqwM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F5H25LbHpQEEzfaXw652KoSxOS4hRwXSVfq807deuqjHO98gY/O9EvBaV95u5QCRU
	 AGb2XlgOf0yw4H5ioIaHvUTUQjEQ20+mSQSoDc6P/Ob4piiTTrnqekcohUHcRnCNRO
	 uroC5RaJEsGdiQX68O6VBPlzUehEWg7iuodEHIVV8H4msDFxIse7UpRwHHuhp9BtPD
	 baLE7lLln/RNgRVDKKb5/mh4CIbxoxVdt/6Y43LRP+8yho5kEoeHptBhCFZ2FdRaSr
	 DtRfH4UMGE5RCtEVXlaQG6y+AX4vLlVeMeXF/PboZJuQhjX9UMKaOn6F53cR9TBbxZ
	 C37xSVA/Axdtw==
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
Subject: [PATCH v2 18/26] perf dso: Reuse resolved binary_type in unwind and intel-pt
Date: Wed,  9 Dec 2026 23:49:18 -0800
Message-ID: <20261210074926.84472-19-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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
calling dso__find_binary_type() repeatedly or reading binary_type
locklessly from bitfields.

In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
and dso__find_binary_type() have resolved binary_type, so use the
lockless dso__binary_type() accessor directly instead of
dso__find_binary_type() which requires locking.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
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
2.56.1.987.g2ec0ab4260-goog


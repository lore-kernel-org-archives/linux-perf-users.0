Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888975;
	b=OimxRTWDTI4Zhno8r5SDfJJJgqtminSpZ2TRGLnGmWRZFB7g94exe3HNEoDgTD83l6HL
	 3B0eIZLlRHnhiqtBTE5SNpOnIt45h+Sy9BGnpWoTgzGpExJ3FFHTIKfgPx0xNVM/eoSpI
	 YMoPHhQ93L5nTVquBXB48oW5ie9+bmyhiRaRQWXDjCrLRQ7qfQXhzIyNKx+/284ml/OQp
	 tENgTsXBg9U8RPWlw3kLkT6uGn2I/4dIXL+okl6MKN5nj9bJ+V8PBlSb61PH0HWsJpeMq
	 rrSnM2D+QW+SF454tHE7xlPIolfZRGrS0UJRp17dlkRkdxBqI1m4bv18CGaJKKYWkbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nLUB0HSXnVtGSMmjsBvbQ8ncp7RBMzxjS1Kngh3+Z7o=;
	b=IelbQW/OUnZKy+dFJA5AWpgIXYFAFPknBY3AwFeFSzqzYcVR16qagLwYNsuT9cb4SG+Z
	 BmMiZu4V+q6TX5PqR+oLWTouZX2UfBTJNCz596QzHqi2e6kGQA2piVpbHBnp4ZmPOXCwv
	 +RI06tQ0VcIyatoVvvCkXcFVIrvknzjxxy3Pxx1VqLxhwomlqWVt0kdDueQ4OJLxiyMDr
	 dPWrEkKoV8KLwPhpGGAhYeALHaeip0KAVmUhblWGxpzeaTV93AvESf1Dn7HhbJKSD9qI0
	 vr02r3zv3BajdWyOQXsjkodMdEbFv9/SFfZwK7MVkQh0Pkflln+5x8blwCOd00Lk1Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhzjKlUd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9127960A380C;
	Thu, 10 Dec 2026 07:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhzjKlUd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D186B1F00ACB;
	Thu, 10 Dec 2026 07:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888975;
	bh=nLUB0HSXnVtGSMmjsBvbQ8ncp7RBMzxjS1Kngh3+Z7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QhzjKlUdGUJ0vJ1WKmSf2h3iKk9hgCFT42Ex9mmMz+UCC1uZsk4J0ulsmCF3S7Hzl
	 7iGtPeVR2iMzHqrfZkrBH1455D2R7qhAs4Bhh+shJAYlp6bbrRqO2rV/10uAZl78L9
	 NIVmNoxFRIj8wr3FzuUNCOGs6T3MDfb0vy0LqVtVh+EjoEcskyvQLVnOudRYfv3yif
	 KrqevQJKodw6XA9D/PPjTHJF1aMbFUYCkSEa6VPkXQur/APpsd2R/aUYm2my6Q/vrp
	 12U+MfJgrn1FLC3Nu+3JbOeVcunYT0+smn9txRFHQfxfoce/S5EjTsupYtnLRqUCoy
	 devaT5eRRxh3A==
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
Subject: [PATCH v2 12/26] perf dso: Pass binary type to dso__data_get_fd()
Date: Wed,  9 Dec 2026 23:49:12 -0800
Message-ID: <20261210074926.84472-13-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_get_fd() instead of
assuming dso__find_binary_type(dso), and update existing callers.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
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
index 46fa272147fd6ab0..5192630e191bc5fe 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1125,8 +1125,19 @@ enum dso_data_status dso__data_status(struct dso *dso,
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
@@ -1159,20 +1170,6 @@ static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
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
@@ -1809,7 +1806,7 @@ uint16_t dso__e_machine_endian(struct dso *dso, struct machine *machine, uint32_
 		return EM_NONE;
 	}
 
-	if (__dso__data_get_fd(dso, machine, dbt, &fd)) {
+	if (dso__data_get_fd(dso, machine, dbt, &fd)) {
 		e_machine = dso__read_e_machine_endian(dso, fd, e_flags, is_big_endian);
 		dso__data_put_fd(dso);
 	} else if (e_flags) {
@@ -2321,7 +2318,7 @@ enum dso_type dso__type(struct dso *dso, struct machine *machine)
 	int fd = -1;
 	enum dso_type type = DSO__TYPE_UNKNOWN;
 
-	if (dso__data_get_fd(dso, machine, &fd)) {
+	if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd)) {
 		type = dso__type_fd(fd);
 		dso__data_put_fd(dso);
 	}
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index a2596365526f3346..057c2f1ef05e67b3 100644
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


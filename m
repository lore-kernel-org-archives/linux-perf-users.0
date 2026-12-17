Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549432;
	b=VtHDBzEOdQqMlG7ERvRpYIJdlOw7EXBdwpgSzvQUMoA2WIiCixAM3NSpXqNZtoqVU/Hf
	 +wq/oOEKKfM5RzCRxOOUWq8aqh9YxSsP05ihm2ioZ8dHDryIjOsu7RSXjIMuemGx2EgEF
	 Mtq3F1wvgUGKl+2eMUGKKmryQUeTpy9y51kayWowubmvhSD/RGGTw/BVLIrPPZDuhfk+Q
	 AQjcXj7x2TAsGusIKwLRphH+euNtQC+GIyNEhSQpOlPOhwGKKwExAYpTtcHCEXeUk4iaz
	 jKGlvG+6wHWK0FsM8MZQgLZQpEzsszTOA2Ls6AUMNNKRpZ09h/2nbPqtJ6pH4+GLLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ir2fmK/ULMDQC1mxNp72db8KGErETw6++o6qwi079DE=;
	b=5nQGmdxKlmkU78NTNXFr4hzTgElRAT7jGhSWSkwiwKBKLAinSqNoFcqqFySYdi5kezLe
	 P1eeYRx0hXW1+PqtA8G7KWjKzHkoQA5Xn+3vyp4DJGnVp+QGgj1DqbuCgtwQlGLD/1yh/
	 YyEvuILF182NAf0STUTi/EwhsAAV7JXSlj7nmHNhGvKhuhDJsjVXdg6Cm8DmMlPVWcFG0
	 JpFqn6jXfn7K/g0CY+zK4Z53lnHz72TmikB/rtDo+kdlNcNaBVZH3fUs1Eh/1jNT1iku8
	 V0i+mZcTr1uX5ANkhbs6o6Ithqxum/TECvw7UAFXkiN7oNAK1pPMWRyTo8QsVvFCsqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQfyXTE+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3237D606A332;
	Thu, 17 Dec 2026 23:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQfyXTE+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9780D1F000DA;
	Thu, 17 Dec 2026 23:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549432;
	bh=ir2fmK/ULMDQC1mxNp72db8KGErETw6++o6qwi079DE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eQfyXTE+z0641xsJ2+uGnEbPQbP76+IFnrOAXVrQhjSDQXaKJ8Ay37hZ7NO1zx8GX
	 oHOJW5HmQvjsbClrNMhN4/vnziRyQxkAtKIZYY9y/pyc/VDQ8F1p/A1zYDLfPNBlAS
	 7IpsljKH8O04pJenmNW21XRljgFTISVrqLWLQAGhX+KU4NBo/W7wBn98KejRfmDz9F
	 01uO6yJpAo7Eu0Su5Iajb2UL7DOLhtSYeewfmG5g+38B/mzoW3njNlAnLN3Mqa+XEN
	 2e0lM0uO1ozKHZtASp0UV9zbzMY3mF+8BYzlB139TMZ8wEbcO7LaxFW0NW0+IKdqNd
	 yzAfOopYtgzgw==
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
Subject: [PATCH v8 05/19] perf dso: Pass binary type to dso__data_size()
Date: Thu, 17 Dec 2026 15:16:49 -0800
Message-ID: <20261217231703.1736290-6-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_size() instead of
assuming dso__find_binary_type(dso), and update existing callers.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/auxtrace.c | 2 +-
 tools/perf/util/dso.c      | 7 ++++---
 tools/perf/util/dso.h      | 3 ++-
 tools/perf/util/intel-pt.c | 2 +-
 4 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
index a5d87ff05c065db7..cc8a30f69d6029c2 100644
--- a/tools/perf/util/auxtrace.c
+++ b/tools/perf/util/auxtrace.c
@@ -2962,7 +2962,7 @@ static int find_dso_sym(struct dso *dso, const char *sym_name, u64 *start,
 
 static int addr_filter__entire_dso(struct addr_filter *filt, struct dso *dso)
 {
-	off_t size = dso__data_size(dso, NULL);
+	off_t size = dso__data_size(dso, NULL, dso__find_binary_type(dso));
 
 	if (size < 0) {
 		pr_err("Failed to determine filter for %s\nCannot determine file size.\n",
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 3522a9b2edd3b34a..fa7ac54ce2bde841 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1661,16 +1661,17 @@ int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
  * dso__data_size - Return dso data size
  * @dso: dso object
  * @machine: machine object
+ * @type: binary type of DSO data file
  *
  * Return: dso data size
  */
-off_t dso__data_size(struct dso *dso, struct machine *machine)
+off_t dso__data_size(struct dso *dso, struct machine *machine,
+		     enum dso_binary_type type)
 {
 	struct dso_data_entry *entry;
 	u64 size;
 
-	if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso),
-				  &entry, &size))
+	if (__dso__data_file_size(dso, machine, type, &entry, &size))
 		return -1;
 
 	/* For now just estimate dso data size is close to file size */
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 6da6d96eb31a5381..a080d204cef17f30 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -961,7 +961,8 @@ void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
 int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
-off_t dso__data_size(struct dso *dso, struct machine *machine);
+off_t dso__data_size(struct dso *dso, struct machine *machine,
+		     enum dso_binary_type type);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
 uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, uint32_t *e_flags,
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 95769d0fc8e5afb4..3791ce5ec23dc464 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -585,7 +585,7 @@ static unsigned int intel_pt_cache_size(struct dso *dso,
 {
 	off_t size;
 
-	size = dso__data_size(dso, machine);
+	size = dso__data_size(dso, machine, dso__find_binary_type(dso));
 	size /= intel_pt_cache_divisor();
 	if (size < 1000)
 		return 10;
-- 
2.98.0.rc1.299.g237ac43ce3-goog


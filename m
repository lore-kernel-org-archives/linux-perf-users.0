Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052665;
	b=0vN0EfgR+ndQjmSfuJgWArYlXa6KSOUdohnuTweq8URfxQ6kwJwb5vaAZYro1UrBgj7Z
	 Cziye5zHEUQhV0KQUYAxDirEqFtneSptoIWzsneBGCDwQj14YD0aWjN7ltF1OuRq/dQw3
	 Pqml/8tCN+hSzPxnZ5Jl/XXbPOW9qHSEewC4oreGsNYahfD5em0YORc2aGdL4z2x9hpfm
	 tx7kIjrQUX9A3V1PkGmBQTNRF957P692xNFh9ziZtRoESjScLWhBh8b5lMwoy9vdjlYjZ
	 gLIPGIOe+nfpgMgSTRNz/+XkzE74C1ijrBB1ihlZxZfBeqRkL3oxyqDJwYWBCG/1SYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xxXj0ybaY/NTM5oyZJaNyy+VjWIq9XFkCe5MoPeHQnQ=;
	b=C6t/w5gwqZVu2mA/RiLc56eQh7EhLy6znoL7Kduegc43X04lgDid0PwlC1jBdby49aFS
	 D+zYqBE5w66ya0bI8wfK7c/JLtdjTzRkiFZYaz6hxj4R3HcLm87WauxLuS7hoW+uNnms2
	 Hn6bnCadtPnCvPBppLbj8vfXYl3kQFvYMyrRVFlJLprEcRKNWqc6c55gaw9km/JKmTryW
	 4RCWJg3ISLvx4JblQ+KREf5N04HYs7LNgsRKzujP9kipMHjkkGOBGf1InKRE5hI0G/I8v
	 IwHkvID/P3/6yxJbpglFClgEc6Radr6e0dyGfAF2gW6AbqXixV24c7oZFad1NWrZ6Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy7dNpBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386BC606A68C;
	Sat, 12 Dec 2026 05:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy7dNpBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902E61F01565;
	Sat, 12 Dec 2026 05:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052665;
	bh=xxXj0ybaY/NTM5oyZJaNyy+VjWIq9XFkCe5MoPeHQnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hy7dNpBZrZJ9TRcpX8DUH4M86X7mmwYIgsiKzbrc4NOCMUO6GIKuTjX9cdN+lp1OA
	 N5Lt807JoNXXRbsuYeDSnusUchW7Jnu7dwxGyLmzJSIC2O0cmC1KnBCIEp8B+zpFlL
	 0zO2V8K/Ky2QrsajVMpT4quVBC5yqENVnXrzuiOd3rZH6ISFPUqwNadmxLPK46VXct
	 fjrym0FaW0KTdXwxHIwNDxiwabw/aNh+upK6R1qmRcVRyr645yGZbf4spqfy7L25qC
	 IvRmoK7RvKrJj7+ZpN7P6JEEmG1Mksbjit/l4KvBeETNKccJAPrbNCPa9xOtvc9j8u
	 j9YW+opshJrNQ==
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
Subject: [PATCH v3 13/26] perf dso: Pass binary type to dso__data_size()
Date: Fri, 11 Dec 2026 21:17:22 -0800
Message-ID: <20261212051736.195902-14-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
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
index c9ed9d0330021702..bdc49c095f5415d7 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1621,16 +1621,17 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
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
index 509965d51122d354..eda0402b70e4dd0a 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,7 +944,8 @@ void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
 void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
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
2.56.1.987.g2ec0ab4260-goog


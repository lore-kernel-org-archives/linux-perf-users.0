Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443511;
	b=DARpibU0I8IEQAZnoUblB5ILmzexXja0CUQbyjxRYexjcJK/3ZeQGUupDMWt1k69iOA5
	 Z5Iz324oqDgaN91jdvubRnLKovXlv2MbZ/zrt3iw58tPYbe+ZDfEMbI5i0ZVVbUH2YEj7
	 WPP0sBwNnr/d/OgZT3r0mSJdLz+MammgRhPhyucOpAqAhwXBbjUwJ0amtg3fFVTmvTjE7
	 QoEqx4bcCb411RiLVV0rBq9Vt57ndqFZZ+o3HAFZV+EiMpC1uWXTJ5iu3DWbM1cVmMVNU
	 lCnK52S2PI/5juhn3R9dewZrjMDNplwqvzXCKs3SDcL4VlumT1m7GU3VvAK2/So8IEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=REZFFjG3WLSWkaQWe+sQvA9Qk/kamALeSWUcU2uwp/E=;
	b=LU5KvqoRFqKxRkJXQ2U1co2GQQIoVADe8FSYMSgIECT6eepu3+RQf6GnUDrUNn8RLpqG
	 uhU7KyleeJNCvWljcJUi+e//awaQBiKK3WFn5WBDcKgWI5whlvCuKUwwziiGqtSc8tq6x
	 rfE+A9qn+Th4Np6ACFaZg1JUlEyFZnWD2JJXVTtgOleyazBoo9BLQ4ArTwUqdtvqVLOS4
	 8T4/0DQCGkUvleWh/Pm2MbtxbAF4Dcm9WVnVzuipoNMDiYrzNv6F1LOiYYvRh3IBioFnj
	 WuQai9xGnKSxoHcTFcEgB7/rTmpEMuctVILWpf+42OW3Fnp6HGRwoZKylRwBX3jC39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP+DUJsF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0837C60A3822;
	Wed, 16 Dec 2026 17:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP+DUJsF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 713E61F01567;
	Wed, 16 Dec 2026 17:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443510;
	bh=REZFFjG3WLSWkaQWe+sQvA9Qk/kamALeSWUcU2uwp/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KP+DUJsFTgyJV6lsvqMreQlTea09yJfvzOc5jpsbJ9toDtGYIXXAK8U6RJoQOlVIE
	 Vft6iVrCQqRJz8yPkAkCA3AnkkPeRPEvpHATUfy4sEiKnCMApHFZ813nu5BikdUlQy
	 IaeIs/laJoDojEKYMWcKnqQcriHOwGaYYVlGknwLvfLb2umGQvxCsrLcYocnk8NvJx
	 9KlFl92F5XlqZ6+OSLL3yayufHsIcZ+Lb/urUM9KsaYEgnakiYxKu2cP8JOuHvArGD
	 mvEHIRTL7PAztpjRce1h1cK2fsYH8fsbni3rdJgTTD+tUMqGLBRm4wVBowa8FERkad
	 OqPsw9AX9YlYg==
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
Subject: [PATCH v6 15/29] perf dso: Pass binary type to dso__data_size()
Date: Wed, 16 Dec 2026 09:51:26 -0800
Message-ID: <20261216175141.1175133-16-namhyung@kernel.org>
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
index beba06b1ed4a3983..546999993b057d28 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1625,16 +1625,17 @@ int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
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
index dce71154b9ef01d9..011b2d80b5239d34 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -947,7 +947,8 @@ void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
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
2.98.0.rc1.278.g4ba0cf19fe-goog


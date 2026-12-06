Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597258;
	b=yOPlMJKZi5VFk1DcrA0rsjh882kghFsHSbGdmX1ZDacIzzL2wVTkqJ7JoEUQBR40xGD1
	 YJIKVN0L+mWaBVET8fij/U001niHGwmZ5/62jWhGFLbe1ng2E59bAY2Mb5CVehy/FD8I9
	 QDq9Pw1oPImWGmQxIsgY4X6VDaSTMrYYdHpiM6HAAupi97MofhIR1hwCiTpE8KS/zbAzD
	 SP0S0fK7++wwlmXVDROr1IXlUR2yv/Q6fO8LJbNYmEfU3wnYLsxS9En38At2Hjq3oEkDX
	 x/FAey1e/1e4hLB0r/q1qqinfJIXER5HiFiKCNn7ct0TZTrfeCMLVrQvAFYiSdDrtoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2nNiHSHFJujB7L8IOwb0rvNf6cd12FODxRH/Ds/srGw=;
	b=iQSSdIOYQC5M20eQaRUKLbiZtTUX7Tkk5t61vM41GOHSF2bf5mRR8bFavaDmnMa+1k7s
	 t0n6VqzKFug68WbO1ZD6Cm3B6Ii1DgaIUfL4r92TjT8RhINSZ/2UEwXjILrJlPPW8SMkI
	 9PWKb8lxWNi8N0lWONfck2FOkYAuMMwM9kNVGpl1U+gH6Nypqrfls99okfHRZEoSKEBho
	 VSETOoKcD/AYj9DmAHXSQCSJ/hyKqzlW62QtK/GzobW02CDXVVo8jcJtxWuAvTepPPctF
	 LWlGz1ASGq0HtIfOPUO0FVJ/4LOKRPMu8F0hm7oImedmNcl0gPUR8tde3G1mKhPMG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7np90T9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359DA60A263E;
	Sun,  6 Dec 2026 22:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7np90T9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC0E1F00AC9;
	Sun,  6 Dec 2026 22:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597258;
	bh=2nNiHSHFJujB7L8IOwb0rvNf6cd12FODxRH/Ds/srGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g7np90T9IIV2ech3/n3btDpf3XVtcJpbXzIUMZuKQjiRpA80u6SRaVadvSsOMilMW
	 MSa5PmqKc2RoCOXSCraQmk/SlaKTPLmnTOj1jQhlwx4rmWVCkMMHRgbnR7DXu7umQt
	 MthRSYN+25OqS1FfpQeMdi/XwVryAAfWM3enYh9yRo4il+HCjhL9vrqcPV2/eYAtG3
	 gH7yaawt41lV6oln/HARW5D50blSm4ES60lKouYkXXCrKsBL9usYvfqqtmEOBngzPD
	 ukC93e6+TujA9yK6asBqtXPjgSkrEGcypo50bRgAeehOGP9iAa48ZhhTrGysiFnU/O
	 hUgaiJKZcRpug==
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
Subject: [PATCH v1 10/21] perf dso: Pass binary type to dso__data_size()
Date: Sun,  6 Dec 2026 14:47:20 -0800
Message-ID: <20261206224731.3306351-11-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_size() instead of
assuming dso__find_binary_type(dso), and update existing callers.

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
index da2e818a34aa2ee6..d5c38c4304b795ce 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1562,16 +1562,17 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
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
index a5e70bebb58b8cc3..0f8b15366ed70561 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -942,7 +942,8 @@ void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
 void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
-off_t dso__data_size(struct dso *dso, struct machine *machine);
+off_t dso__data_size(struct dso *dso, struct machine *machine,
+		     enum dso_binary_type type);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
 uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, uint32_t *e_flags,
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 663d83cd5dda0bd4..dbe7374e7da051b5 100644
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888976;
	b=IZ1veDTm6mL91fr3xHwwdTlUDl8uOQZxxva4q4rSrePYPpivOAdX+G7gIle6PTvbpdwR
	 xTbhRE59Mvve98cuiGjvhQpugCZWm2tPrbOaFD+YF3hI6AtvzNIn4V12AwnV/XgiJe7rj
	 uMzZhta6VwHU4nzndkuXGwgp21Makcrbe9ceWN86ywdjDKn9hZsCYjPlKOa4KzvxIhWMx
	 tiD3bvwcRUP6WCWMZXUgTF2pTk0wgbnA8P5zLno1w0nccLiCqLViWa+8ePZh8wkrNlnsr
	 zPcN/Xn4OAhgH8U7ch306fvvu3H0sDsGiWabd4aM8Kft+/Q1/8t8Z6w4m7dYV5tECnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iQOTPRg/DWsyLLgewd9rvrc4K/xfcIoHMVKyeJ0WqOo=;
	b=y6LWqQrKHHLkJ0cFuQnl2nwtwt5S8/7oIJ+VH3l75QrbGPE0SH1UCMVcOv/lQYQO2QHy
	 YtbBbsfu+p3x5o47jSAeFjEEzVIrjzum2TXZkPupm4Pz5zo1slHX4W8BURs5jlZeoAAJH
	 5YAqTNXKvdZldu89wEN4iWrICHHlZbvJbJ1+UeURrmki5TBsxdn9xZlF2g1EkhgjQX1te
	 1cwfvnWhNUQCDITbMZnOoF2NQKIcvarFSCH59sxJ+sjo6kPi9BfKvUw0ph9Nn6+AlS9Bw
	 qzE+2V78yuwtwu7jyTCqYSsyXpL9LcHL9hLqSBXgN7abaL4mukoBPLAvaNg5guAffLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaGyyIUd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C64660A3822;
	Thu, 10 Dec 2026 07:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaGyyIUd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8479A1F00ACC;
	Thu, 10 Dec 2026 07:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888975;
	bh=iQOTPRg/DWsyLLgewd9rvrc4K/xfcIoHMVKyeJ0WqOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CaGyyIUdFE/UubZVGdJDcIJnQuGBkukXd13rMEL3ZDVkXyTPmkjekG686LIQ1CCvS
	 qNs0meKmKzyMSHOP6YW17oyYMfWv6wPDMW1aE4+WV6hKUGiBeG3RTCXfLJyzSfMohz
	 CFcBLaAM/T4c281Cf5L4kJd9qsB9OmZhTsdzXcSibjRihZJRawTPBSQgJ2+jdRoTQP
	 yoA6u6sgwzAki3iq8kiYWJiGgfjcC/yHY2TxlbqkQJPO+J1hXWCNweTk3s1MSl0VY7
	 rIUgMFpxOssdqV52B1EULApx2L+qgkbytJvRysmK56OJbyruAnSzUoiiRbS/9k5hMd
	 cWeZ4xd7fAdOw==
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
Subject: [PATCH v2 13/26] perf dso: Pass binary type to dso__data_size()
Date: Wed,  9 Dec 2026 23:49:13 -0800
Message-ID: <20261210074926.84472-14-namhyung@kernel.org>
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

Add an enum dso_binary_type parameter to dso__data_size() instead of
assuming dso__find_binary_type(dso), and update existing callers.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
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
index 5192630e191bc5fe..99efe5e2a45ee1db 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1618,16 +1618,17 @@ void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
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
index 057c2f1ef05e67b3..3ea5a681748827d1 100644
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


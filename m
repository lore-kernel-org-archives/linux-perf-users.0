Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400841;
	b=QbwcsjtHZ/Fnm4cWD88++8WjxHTN2rrbLoq5/PqSFAiehgaXrtgFelF/mUPQh4Gw/AoV
	 7JDN6zhwM1bMKFE6xbsRYak+oVgOMUIDTFKhh/cQ16LWJ7l7F6bY7zN3s5jw6NpBPub8R
	 aMKNrQgqE+HyNH4KVHODd7WGWRvi4gvaD4lEtkS9g1kYKkIKPhqNt0jtAc2VfIEALJC9g
	 Ge/3zdQIaOZu0voAoXaPvPN5DCKjp86652vyGhRLEljjXN+zUk2yRVYqK40iaup4BG8gq
	 uRb9VlgSoc9IebqR0YE5jhSQJDxAHhF9AH/8shGS19l6EyJcIa8Hp3xBqzqBC8rZkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X893OvjU2LfS2M6xEC4HR5H1DGB+gO+l41lGRTMkG90=;
	b=CpWwvHwnVUWjJI+CcjPCws0EoWJQeQZA6l66sMrRp6YVk/6DNZfvpaTr4C5zqm7MDEmZ
	 bCBqFXw83OO7V5+cMyKSbdqRu9uYac1oHE0kpR75NTBzSmbCmDcfs8THUXeETHHL5XV6N
	 nZP9BNm+UrzoXSOzhKfIROpLwjYG/SNZyBYCYiRN4uEky6tZc+QPjP4xSFGOHje43KQIT
	 Krm0nJmkFu5WVrIV/WTvosP43ZCd+1OiGnaSZrwWJPUPXLHaRs9m9Tp7wcbNwKY6VyLj2
	 Omoq5jxdxKN7LPX5oJez1WCFB2IhRFqCcxz5I+fVWBmDsPhz+IM9U1wYzWX9RIjWeJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+VMAw52;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E01606A682;
	Wed, 16 Dec 2026 06:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+VMAw52
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC141F0156C;
	Wed, 16 Dec 2026 06:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400840;
	bh=X893OvjU2LfS2M6xEC4HR5H1DGB+gO+l41lGRTMkG90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F+VMAw52mUxeACilghLbqTcVrJLneHRi6Z/8bJ38lX8/2p+OCh05+G9dqtbAo4g2t
	 JYdi+6nAz1pFUfz1EGvDlBA3bPcPKjrc8vUSlrNaKEPuMFcDY+uNn/WbNHgHK+oWXv
	 KoQVHUDKa4O54OUfNA/1zlqul5yGIDgyyboMKME7pSzZtHBCKjXdmOLSb2XxOd4NgZ
	 0YUuEhAwoQEcmpoEQbS5fQcokPpVKlUibAPr/VFFykO4N5iEoxaLkrqMpXjfWKrC6g
	 TwXW+BoCr0y9KBXL+fn3gJJFvEFB6h9Vl/OnixNICwBCMSUwL3Clmj8GVjdwlRs2IH
	 AoQpxpwhmAQRA==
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
Subject: [PATCH v5 15/29] perf dso: Pass binary type to dso__data_size()
Date: Tue, 15 Dec 2026 22:00:16 -0800
Message-ID: <20261216060030.1035826-16-namhyung@kernel.org>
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
index ce63a90317c9a2dd..28417727155430fa 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1623,16 +1623,17 @@ int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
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


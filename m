Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455048;
	b=eifbhCcK05COCntHBbauegxIKDwBUXjhtoFmbNbdGNd/obyta43aiSmS7HLsQbg9/F7n
	 i3leV8uJNRjEUtwrJKBz0YreBTmrsQM/2LKe6djSzxSKu7CVETayeNpwY12bcHy3FVRFL
	 snbQ+KhXA6pEuOXAiNY6fmXt6t7gLutKr/9aE7NVR1rIEYGcWfffFvjVKvhGGxXBzq1ZN
	 nsvX4xlry3yZpIeTSrm4jvsJGhfgKrfyYw4uE87k/2Wajd+u/rQyT4FNlsMPVM+O5ZeBZ
	 Z1PxZk0HP+PGTZib6PGzosFFYiaiPFnoeFk6KYzRHCqX9HxQPaJ5vvseRUUTq758H1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=REZFFjG3WLSWkaQWe+sQvA9Qk/kamALeSWUcU2uwp/E=;
	b=IkGpSUB5KP5UScutVoo43Rusw6Cw4kaPgUu2Mjm2yenIxgcG2CxKgNVRyqgSove1jwaK
	 CPRCESBBGGTq8yMTgMGhowSLJNdVBk/NXp5fU8q2tLEejZWoEeqZU7uW2PsAvmhRo5tVT
	 zqGadhLOri8EtB169kcfB1YPeEI6nPo28UwjZgDAaDcu0K3ix24MFmoLStmEtNVfV6C2i
	 qGSvMKQyiU+LQTBZS52v+q/kNl6T/YSwe5iyyEkJnSnfJmUxsbB0r+CyZ6zwwcZEvaHI3
	 gQZILhXZQPNQT6E9Gd/+mlCuL4oiC0saqty5H+ILa3aZ2TII4qsWSbGVW8nEUZgZ8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUOaq0qg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B45E606D4A7;
	Wed, 16 Dec 2026 21:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUOaq0qg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2D81F01571;
	Wed, 16 Dec 2026 21:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455048;
	bh=REZFFjG3WLSWkaQWe+sQvA9Qk/kamALeSWUcU2uwp/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CUOaq0qgYFt+a4T+AlToLGTCN/rg4lg9L2MHec+/uXOgU4gv3NYE96Bb3whnK8A0B
	 8cgdNCIGGlFrLENPFWl3+zN9ewDoJMNxykXwgUyuii1mYHOlfblEZK4mSRzQuoAyZv
	 L6r7vhDe36LGwB4Kh4svvpLW2wf+68hKkKnmKy0bd8/nZrAD9IV16zFZPqEEDqlQg9
	 4ehzurl20X4x0Ln/92VZDG1RYH8ifVGD+7O0NqO3O28d3kufyvH9meTaQG6vVT6mNo
	 cm4vyURea1l6BiJs6eq++iXqjTYw3Rs3gv1R5tsLtjSirC+7tdyTDQkYopizJTbKlP
	 ITyv0FAieG3ug==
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
Subject: [PATCH v7 15/29] perf dso: Pass binary type to dso__data_size()
Date: Wed, 16 Dec 2026 13:03:43 -0800
Message-ID: <20261216210357.1287996-16-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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


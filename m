Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206684;
	b=XVn48R/BE8X8Qn4Ll5J5YmCJWDrJhgAmdCQQZ8Rw1jba02LgiHsLZa6wRWzW8N2ogLuy
	 v0PsSQzXha8qKpIc86ctIFiT15XAOPeiQk3Zk623VuCG5A7a8K94x88yv3ji7tPkfRoeK
	 0CU36nNwVO8nsw/ILEAOHzM2J7T9z664tTPrDw4rT5uijKGNybm7RZDlYv48XfPkA7cIU
	 i/j4HclQKumVLUcSGJIE7e7UX4TANPkCmRt6bZ4UXkYi56FCyqdvEwv8VcvJPlvUS6mcF
	 uld8PUnBCJ6wZQ4UnMHKGS+V1O4RoPJ8+dU3+f4C929qH6AJRq3RL+RIo9mloTXNpCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A3FcBLni52cXZDJMKK2j4pmWg2oFpukxRS4vPVRgXhM=;
	b=lMJ719OFK7StUR+KpDgRrMUELMQfSm1VbnNNbUwDjcmCIlzOcR02/A3UKEs2o9PU0KFB
	 EvRjg74W36XCXOLIzX7Ymlz+YlGkXOpjIcpcl4bYhJROCzepCafkZlKO6CW+Bjk9qt6QE
	 drVIl8Wa1SpVhBwuWPzf90h7x7BZFutadWCq/U0Sj5ZBVK/2G8me0i4tkZWCbxBGk3RIp
	 UI+Ly3jGF/m8aat6fscc76rC1MMmFwFbwkiRJaDCILPNY3TUgT6/chDNWzcKqk/D9AHh0
	 NCLOpLa0B8dkB3XhzvrOwVZN9M0u9cazmsKTyS7p5zIRaKkNFbiCx4KzsRa44ic7/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEZ3tZdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3541660A2601;
	Mon, 14 Dec 2026 00:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEZ3tZdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045661F01566;
	Mon, 14 Dec 2026 00:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206684;
	bh=A3FcBLni52cXZDJMKK2j4pmWg2oFpukxRS4vPVRgXhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jEZ3tZdTATTQkERYRvilJNlyIDY1Dx+r6+Ojk4+Q8Z6LTpNJEOA8xTUpprPvgIMP7
	 OSX7+OxYW5cjTJhqKY0fLvUajFWimR1ppvLHfzQ+CqfKA16snlXfjye2xvn7DKzhNz
	 j9BoC0vLGRyAP1+7T+L2mvQaamgam8cW/D/Pt/K9EgB8Kcicts2hY6c6Vnd5B7Vde6
	 HRjxkWXnzQKtNu22JOLlTlpTs0qf52YwnLFsYjet0hecLrjFFRDqUJShubJznRNDD7
	 e9N9ZJjN0vSJU1mmDy6X/GY6/dpZAjG2ct8NzFEBCN4TZ9KEE4LXvAtLUWDBcb3nNJ
	 jCl3gaF/iSpkw==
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
Subject: [PATCH v4 13/26] perf dso: Pass binary type to dso__data_size()
Date: Sun, 13 Dec 2026 16:04:07 -0800
Message-ID: <20261214000421.407395-14-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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
index b69ea90179de9d3f..da607c342365f3cd 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1629,16 +1629,17 @@ int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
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
index 585328a555d9c79c..83a955f1a920ec38 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,7 +944,8 @@ void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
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
2.56.1.987.g2ec0ab4260-goog


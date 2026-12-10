Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922316;
	b=oCoam0ENdjp4tnjq7yj4M3tOwFjT4UiYMc3knG4cd+jXYpSRw/NFj1/M5VPSf5SHCiS+
	 EPf1psXZq51250cnHy/Uu5XwLZA6IUlXOoEfiTSoBVa4XlPsZ7O1oiwRjv4PN1glQpHrF
	 UxVWfa77YzO4tQ7tYU8WK1rnlLL4jOC0Vr6RPHIqPLCaRueJmGos8S4cDTLlt3jR4hJZs
	 pv0x5+RnVnQI9WAzGoOTBO4InSAM4bl0FwfUapiYgRrCKo+Y6XxJ590qqviDwW3cMo/ap
	 kSlez7zXWKowCZ2f/w8RAIPR81nLt1vji95qWJSaTJzxVyboJ3hOhfh4GFjgk3UkoJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IkF8zdKaGvbdTZXUpjs+FWmD24U6953WtT8vjM0PiAA=;
	b=rqsUQSvPiytXPtaWInWKj/ltZ9DPvJpf7wDh9E2ts2VX94EvbqdW9I9p4nEk/RRJ4NFk
	 nR2RSacr9g93NOS4K1p6jdDAcckxmK2z25lJwoyY4IYkoYB08+zE3Axw4Ym/M2S+vWDVB
	 p6CMcvXRuFoV3dF0ne4LNMQCx7CtXIT82CvecrdghrmtvkBgrTwVljld8dgHy75i9GC2W
	 yFRKENUBe2bp+2QWY/ZlCFahRd/aQ8ppIQtQ8nsHMAy3BLs5g8xv/4gHq/yXbrLaf0j3k
	 EbqmM+B52/G2hZI62U25/QpJfPHOvNBDvagY9HcoSLgWV6F4z1VmBOQorm878vdf0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Az1q/EDe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64DF606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az1q/EDe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE2A1F0092B;
	Thu, 10 Dec 2026 17:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922315;
	bh=IkF8zdKaGvbdTZXUpjs+FWmD24U6953WtT8vjM0PiAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Az1q/EDetGZuRAhJ7SueWbL+Q4DHZx4qweezULhf9wOg9uyxDmGMHp4c1T4q1wGu9
	 9CC3i/0DuXrO1q1LPN4GvVWbc43hmG8UAspH33jx8C6qk3HXt0ZOe8VKytD2UgWy3L
	 VyEeTKO+xDWOnY5SGICp+Rkamir1j1TN1s6RIrlqXaWScsi+DQ1ilqMT1xiY38mef3
	 gbGaMRiF5gktghza/+z+TSEA8gNI1MeZrD4RyiD/zNPh4m1cKR9NVFf5Z+xQu99mGS
	 eOefkt6vQqb73MRA9sZsJqFwSguYFk9aMvULLbqfKU7lf8ZRSI5Dig8vWev7S8SgBT
	 NXxYHBOhWMnUg==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v3 4/9] perf tests data: Purge an isolated build-id cache
Date: Thu, 10 Dec 2026 14:04:44 -0300
Message-ID: <20261210170449.13260-5-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210170449.13260-1-acme@kernel.org>
References: <20261210170449.13260-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

Add the perf binary to a private build-id cache, list it, then run
perf buildid-cache --purge-all.  Assert that the cache listing is empty
afterwards.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 829315856da2c43e..ffc7afa86d9112f6 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -108,6 +108,40 @@ test_buildid_cache_missing() {
 	echo "Check build-id cache missing entries [Success]"
 }
 
+test_buildid_cache_purge_all() {
+	echo "Purge an isolated build-id cache"
+	local dir="${workdir}/purge"
+	local cache="${dir}/cache"
+	local list="${dir}/list.txt"
+	local id
+
+	mkdir -p "${dir}" || { fail "purge: cannot create ${dir}"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache -a "${perf_bin}" ||
+		{ fail "purge: cannot add ${perf_bin} to the cache"; return; }
+
+	id=$(perf --buildid-dir "${cache}" buildid-cache -l |
+	     buildid_for_path "${perf_bin}")
+	if [ -z "${id}" ]; then
+		fail "purge: ${perf_bin} is not in the cache"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" buildid-cache -P ||
+		{ fail "purge: perf buildid-cache --purge-all failed"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache -l > "${list}" 2>/dev/null ||
+		{ fail "purge: cannot list the cache after the purge"; return; }
+
+	if [ -s "${list}" ]; then
+		fail "purge: the cache is not empty after --purge-all"
+		head -5 "${list}"
+		return
+	fi
+
+	echo "Purge an isolated build-id cache [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -154,6 +188,7 @@ test_archive() {
 
 test_archive
 test_buildid_cache_missing
+test_buildid_cache_purge_all
 
 cleanup
 exit ${err}
-- 
2.56.0


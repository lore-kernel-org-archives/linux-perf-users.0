Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924418;
	b=ru/U4jejz5ymZHkdnF06R8Ai/5XDLw3lURKihNnf2NhBUj4ka/9fcVgt9g8ZXxtbt4+c
	 gPEuV7jr0QfQ5lLAwO0IqROVguZF0nkVAt/urH81xI7+6BZ34GwtOtIxDdYfPZ2EMiUBu
	 3IM1MrtypebCVp1tzM/of+m1Wy3sTmIiM8VcSfh2AZ59iDsgSCTlQh8y41fxq5kB5L9tg
	 1tcOk+CXMjMTSdSkatG/atZeJJ+yO82ADOwevuwVUkGO0i0qENUAKJe+zlPXwV36jABzU
	 Xrqwb2Ekm1S6h/l8TEOkUkXvLmZMdycsC34cMf4XnYhXdcjz+IrVXROUJGfH0T6R/pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IkF8zdKaGvbdTZXUpjs+FWmD24U6953WtT8vjM0PiAA=;
	b=1dEBNqBpgX/9Z9gGK3752WT6ikXFZDPuUZnNVWuoMieUGKZKA51M6oZjlAjQFNT9/rHa
	 +NFdT2Lf2UuvMdtJIulePgUwF5Hb0+ear3Fo3vgIKebH655mNLxs5XpOCkhltgEgZpFhS
	 t1dpfKZnfoK5/F/SfoFpPSgsYXPS1dzvUqZgNVe/5tiDLmaoG+xoCdwLqLdQK9FDQ2ckI
	 4RR8ArvsmnkevBkNJJjgUeVpFwkUqzRazVq4d2sOFa8vxmc6qKVnzhJUD+O3SwsIRHHQI
	 CXbfLivFvWdpQC8eA1w6dq2wt/OIFIBy09hXVVgmtjQjTj9f6F2dRWwF+oiuutARAPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlV9dDdH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A84F606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlV9dDdH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 871AA1F00936;
	Thu, 10 Dec 2026 17:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924417;
	bh=IkF8zdKaGvbdTZXUpjs+FWmD24U6953WtT8vjM0PiAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SlV9dDdHeood5b4R5k6afN8gI6Ci9hQqTArfSQIcuHzCVeP6sOH+mP+U3m0JdNQZC
	 pl8SoUG+jV3PS4TtaCb6FhOAFS8kUYSd2VyUIoAmNJBFzUB2jYZHLxD7XpTkpX2gp0
	 DwKXyWvD8zyIdncqIXz4rgcqSH1v8CSMeMIcLOKgpwIK8Y5HJxKO88950NLkQmpDk5
	 M7PtYnDdYysJmXa36mOQ4iaUyZOqCCCq354vbsewp72Cx3kOaKnGNKwT6B8FHFQ0X3
	 OHXUFZfIwxSMmx/lE6Z0GKem0w45LuHibCcAIDoYt66/KkJdV3NVRUYiwL7/TLT+8I
	 +Wkh6X3D5/LAw==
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
Subject: [PATCH v4 4/9] perf tests data: Purge an isolated build-id cache
Date: Thu, 10 Dec 2026 14:39:44 -0300
Message-ID: <20261210173949.23322-5-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210173949.23322-1-acme@kernel.org>
References: <20261210173949.23322-1-acme@kernel.org>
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


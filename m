Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937606;
	b=LiYZ8Dol8PJzTMLVEgrj7B+dOukX0DJKioIDEYMY0eRizeOV5wGVI3moHQg/x395CgV0
	 fhK1+DcWdlrZkH7ebsfaeou0ac6pWj4oM5fNUO+qeEq5mQPFSuG6UQFRSi1ArqDAC2Xbs
	 59k2NM3qi8POWxamhOCgzQ+bE5mjM52l9F0mkxn/MRkr7RnR6LDc/LoHFGvMrQJ1zFX5n
	 pg20h5sdZFWgmY4eVE9H56G45tDVC1ZfM+YDI80A+k8VFob55kGbSlza9SOCeHrj9fsar
	 O8Pu6kJZnscM4M39oyP/46X35/74f0Y8sxFRznYMmbqG6bvYa4X/nsBM78rQIvGnVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IkF8zdKaGvbdTZXUpjs+FWmD24U6953WtT8vjM0PiAA=;
	b=1W03HumlAUat+MQnb1Ow+zW3XXTlZBiusjVkRe/pxqOj3o9K8iL9v3FllFhs9oIte2bd
	 OXbwY40UhDqxDiDnxQJ680p8rVZCbmH09oEOtBMwitQ96Op64d3D8vV2HrqgffMTOmpvf
	 +YnlOc1A3nYWH+FWNAtiHrzaGH2UGLnQ/4rJPXg+ozak5Oc7Wvx5PIhBgZDELCiQy9QiC
	 ZZQ4k42tQTY9mP4weLPzUgLUcJGbo/+EY0YcR0vWeLsfROmydGw1uuLEXecUbkoYog/ag
	 Eq0/q/K06Kk0jTAsT9uRHGFB6BjD3Cp2//EZ2N7CuxjPH5cdhjW1mPlowmkd/Tltjug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="msT/SaBm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0624A606A31A;
	Thu, 10 Dec 2026 21:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msT/SaBm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 693351F00936;
	Thu, 10 Dec 2026 21:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937605;
	bh=IkF8zdKaGvbdTZXUpjs+FWmD24U6953WtT8vjM0PiAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=msT/SaBmtBFDdMZ2w4QEDZ3JB1OWPddHaMwFffXgwnqfjeHzayrKPuej8sOBoe9OL
	 SWPYhweXrvu4IiUmq+NiMXqDTicXHOhhrW+CER/veg2i/78UEnyo3OlYRyxTs9ViXp
	 bO6Kq0nm9BHZ9DqsE6z7/xwVj751UEP7jLvfSjrix9b5Aqe65ufFQ2ZUMiQk+IikDm
	 2SYAr1WYajQsI9HFtUNX4OZG7gkeREscTzbwYrFnhU6M6YO/15JN5OzBL0U1yZYozX
	 vHGDQkjJs3oA/CM5A2NY+2bTm1IBpRItROrjOsbncyJjA0H668SWjqaEcIwk9eSERi
	 yAnSZdlnTVopg==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v5 4/9] perf tests data: Purge an isolated build-id cache
Date: Thu, 10 Dec 2026 18:19:43 -0300
Message-ID: <20261210211948.40826-5-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211948.40826-1-acme@kernel.org>
References: <20261210211948.40826-1-acme@kernel.org>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855335;
	b=2+yFQl/vmchjqxxYOETn67yS4+T2ZhsfhO0bZdlIIpf2C73KUwLtn8iBmrfDuFTnGRBp
	 Tm/Siq/SELMhKVVLT9p0ja/fWxJEWZ4LWSB7DLEiz/wM9uaPMR0J1fN40MBO3WYdpo0k8
	 vGrV2x5SCYuJ5jRVrYuJsddJkz+kKyLHXUN8/GI5JPmH8csGP88xZMzPoj+YVwdDLoZpK
	 7A+keVsoj6h8lJrAtyOXqYsGzOlRnZb8NgNd8xGnhJQYIhJvPA1bIFnxbMRGGJjj+xQ6u
	 btniriZ9nIti3nzKuFBFA3uoHrzszu4AN1v8pxEsmkneI/6xLM5OYjllYUX0Ftn/HXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NP6t3SGU7JLORO3KuYKeBz58oNxpDMTwBJ2noKT/OQI=;
	b=5QgrpypyHf4jvdmMHLQ02zyb5ON4Qj8pAdfNsOBCH+q4kX/pDc5c4mpoFMj+9lnTQknm
	 FbCXBssKGABa3ERX+AHhoR5WB8k/bYMpfZe39ozigdO4GC9za3CVwI89shvOgIlOriEI+
	 ejC5PgiKtZx9iGmg08dT3S2BhaDhj2ANrXLUCm2t2mxeBuR5rcRHJa+dg3aA00REarZXe
	 riKjC0KfgZoVVN/rr449v3xibrsudQLjEijKv5cb6OY65cE6V4POQNRWKd5WfUWZYq6oH
	 R1531OIQcAogcQr/pURX+3Z5CkFIA4wcqLoFAUF7q5nRUSXorP5QSjnvFtTD5GMK2hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm+ln42f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE084606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm+ln42f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BEC11F0092B;
	Wed,  9 Dec 2026 22:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855335;
	bh=NP6t3SGU7JLORO3KuYKeBz58oNxpDMTwBJ2noKT/OQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fm+ln42fvTV8giZuwDfKZJ8rIUJnM8tZ7aBliVQ29DYx8B8VkWeinl7oY1/pOipxq
	 TK1cg63bfQRNDsnrxbetBPxHrzBhj4JFSPpAtestX/UVwMSGn6N+poFRARliXaBJH+
	 /aPNxNTxNSNW9rEr+jObmXvMTpJaangqKZWigUq0qjeAl6FvaWkQIGmyaZ5HjUkT0g
	 3W4b5Ue524Vx/E8AxDq+vG2DtXB74Z78/5GORmT+b7vpgqyNZLffQXDl3ouOHKSFs5
	 SJPbAUFwTG9ti43GU5Ofic5Qq7ZS/Y9vRNrMuz8cHWa97TaSjalMsS9vxIBsj0GHbi
	 0p1nrUQu7W8fQ==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v2 2/8] perf tests data: Check build-id cache missing entries
Date: Wed,  9 Dec 2026 19:28:32 -0300
Message-ID: <20261209222838.8086-3-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209222838.8086-1-acme@kernel.org>
References: <20261209222838.8086-1-acme@kernel.org>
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

Record a workload with --no-buildid-mmap so the build ids only live in the
data file's table, then run perf buildid-cache --missing against an empty
private cache.  Assert that the workload build id is reported, add the
binary, and assert that it is no longer listed.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 03f847f69c2e1177..ad4f847001678721 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -49,6 +49,54 @@ if ! perf test -w noploop >/dev/null 2>&1; then
 	exit 2
 fi
 
+test_buildid_cache_missing() {
+	echo "Check build-id cache missing entries"
+	local dir="${workdir}/missing"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local missing="${dir}/missing.txt"
+	local id
+
+	mkdir -p "${dir}" || { fail "missing: cannot create ${dir}"; return; }
+
+	# --no-buildid-mmap keeps build ids out of the mmap events, so the
+	# data file needs the build-id table that -N skips caching.
+	perf --buildid-dir "${cache}" record -N --no-buildid-mmap --buildid-all \
+		-o "${data}" -e task-clock:u -- perf test -w noploop 2>/dev/null ||
+		{ fail "missing: perf record failed"; return; }
+
+	# The build id column of the row whose path is the perf binary.
+	id=$(perf --buildid-dir "${cache}" buildid-list -i "${data}" |
+	     awk -v p="${perf_bin}" '$2 == p { print $1 }')
+	if [ -z "${id}" ]; then
+		fail "missing: no build id for ${perf_bin} in ${data}"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" buildid-cache --missing "${data}" \
+		> "${missing}" 2>/dev/null ||
+		{ fail "missing: perf buildid-cache --missing failed"; return; }
+
+	# The build-id column is printed %-40s, so shorter ids are padded
+	# and the row is matched by its first field, not the raw line.
+	awk -v id="${id}" '$1 == id' "${missing}" | grep -q . ||
+		{ fail "missing: ${id} ${perf_bin} not reported"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache -a "${perf_bin}" ||
+		{ fail "missing: cannot add ${perf_bin} to the cache"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache --missing "${data}" \
+		> "${missing}" 2>/dev/null ||
+		{ fail "missing: perf buildid-cache --missing failed after add"; return; }
+
+	if awk -v id="${id}" '$1 == id' "${missing}" | grep -q .; then
+		fail "missing: ${id} still reported after adding ${perf_bin}"
+		return
+	fi
+
+	echo "Check build-id cache missing entries [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -94,6 +142,7 @@ test_archive() {
 }
 
 test_archive
+test_buildid_cache_missing
 
 cleanup
 exit ${err}
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924414;
	b=kul8eEJaCq/q/mi2JTmzIT9to1Hk2sO7mTp2p2s6crd2M5FS/C+u7WQIYR9FJAaF6sxy
	 W5wV5VSH39gD56D/y8RAc1KYFzRCqZBJ/qUseswFA4oN0AsykMrvEaUkSn9z/Vme18q09
	 kRdBe3BEu8PYMzFyRDoiLf8LsU+fc/mrLTnGNZQ7fnUHusDnjzWTa9c60JWsyZQL9o+52
	 Rbq7dZYMFj3aowajlB16jlT9fK1/qW1Rr9GuCtOgW5BYpxjUgQtC48ZpU3SJBIIJIOtNG
	 QYFw1bS4imTmfkv7X8N4SRxnRpAxAz7RBq1RmxAzUHZct/uFJIqcxj3Yv/BRSrAfFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NwxryJ3vpon9/g+xK4CKdRwJ+TfnQpyF8UlAZsz5Tms=;
	b=fV9PdVeF48Ai1fYmmqO7CkqASJPHz8yevmCSV3qL0N2ZFr8cZhSxgAgKDQHJVdkMuRCN
	 +C62oUgztTl7GRdLuR/G18hv6NbnlFmB3WRzi5tdSlxHu/Oe5T9y7aJaDzWyRBS2F7RtH
	 2aP6ag9WdsFhUtFFx21ZGW3aqYIghnz4gOkqT8N6bVIA8IoZqPLBk4DKsSBZF5Ifh3ARL
	 gDu1JmCylkv7VASX2v1AUBuivG43OyVYRJOeXaWfc/9H+j8zQPcvcLeWu136UpbUYK3eK
	 0e1YsrJe4gYFDt4Rqvk9X8Yno6JphdrKC0gBHyzEuOzKiL9jpLaLPx8nv2q+02xBoRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTjD2fEE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A7F606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTjD2fEE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66441F00936;
	Thu, 10 Dec 2026 17:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924414;
	bh=NwxryJ3vpon9/g+xK4CKdRwJ+TfnQpyF8UlAZsz5Tms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mTjD2fEEmybzvKcV3UG8tk0ngheDPI9nVw/D2oVY61TtnUKdKNDcW1dSPnCJFhJXd
	 A3sHuJRjGuLZ9w3y8cRQl+VdosnxZxj5BIykcU7ae4I6MbhN7po1+/8VeE/X7Ysomx
	 dDWF0jwnp5g9jO3fVx3WQglysu/Yx7Sfamz1ntq18YQzHdYpUJQrCL/Z3aRcbXbCmd
	 yWQPQB/cAL01cEocDz0dHz924Xypcqo9eraboKJmSCXBFA+6Dm/vhHsg5jpimqP46j
	 DLQZ+XIwmMfpwzxn+UbHUKJOL02bo0kAF2FMOhmBd7gnGlH6qJQXkedijaDWUZ+AAi
	 yD4b0356VfnKQ==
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
Subject: [PATCH v4 3/9] perf tests data: Check build-id cache missing entries
Date: Thu, 10 Dec 2026 14:39:43 -0300
Message-ID: <20261210173949.23322-4-acme@kernel.org>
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

Record a workload with --no-buildid-mmap so the build ids only live in the
data file's table, then run perf buildid-cache --missing against an empty
private cache.  Assert that the workload build id is reported, add the
binary, and assert that it is no longer listed.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index a4778852bc443f8d..829315856da2c43e 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -60,6 +60,54 @@ if ! perf test -w noploop >/dev/null 2>&1; then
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
+	     buildid_for_path "${perf_bin}")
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
@@ -105,6 +153,7 @@ test_archive() {
 }
 
 test_archive
+test_buildid_cache_missing
 
 cleanup
 exit ${err}
-- 
2.56.0


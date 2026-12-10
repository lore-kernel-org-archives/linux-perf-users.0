Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922330;
	b=PZVVeQBfyhDCN3M0an9HXmUC7QdSe6gvgshIBqWj4u3PY2kqnHdaYVIr5IRENq9DABwv
	 IYdGSXjOfhTJaApECb6YQS5CAdzrZEbCJukgNRniSb9nsM9CEmobaITkFL9bhwBBtxUAZ
	 CMlfaekW37KflIIl8qISYCM/QlqrsMXJsCCF3jAeHJiSiXYWeyPBfrnryZfm8hXZpjbpR
	 FNXCCw+2YeUylVvqLv+xk4OCKDlLFqGBgCU6WcGPB9g0XJgzRtBRjHRpPnI+u61Cor3I4
	 R+FXA9EdVP0zdZ0m9f00ejCTA09khJx/wvDmy3xQ5nLX5yZ+Keg9tFA+QI80ZCbgUNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4jftBUzDJ/JN0UacmtXRpJFqHHjUh8hMf9ZhP6OF4GE=;
	b=UNXUnESfKZ/Dwjmnzq8LJWQQi9OodixRyCqiIa1w6QnwMbMO1mpWKiKL64IiRyihE9N2
	 GZuGFiN1GvKJmMb5sjC+6g7JdWKVQRpO3e9JV485M06ndhrKESymmR4LyVOAQaasdTqSp
	 2nMWaz72ON3NmJqO3Z/1L3AgPBPYtYe84uyKcXppq4j0BArttobhRm+ulgYTtW9Hoesxl
	 cS4x/vEtufKLMwnV877+Pbw61mh1/NsxmYkKzFA8ZJOyibNcCO50E0VRzCqlaiHp/uAjm
	 p+n4LC9abqIo1WJ4IkFonDiy0BRX5TBF08I0D/0N8DBO7kC6dE69phzZqxMITIQxLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp4ftz2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333F0606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp4ftz2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5FF61F00936;
	Thu, 10 Dec 2026 17:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922330;
	bh=4jftBUzDJ/JN0UacmtXRpJFqHHjUh8hMf9ZhP6OF4GE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lp4ftz2D3ibKqdcHUZ4stS/QyaL3kwcYpgN0OkhQ0VN/7MqL0o0qsj4hpUK8adt/f
	 /GN4FCenyyynnKVPeNm/ZuTCRsXO/pFx/LLP8Y31DLoQy/Rjb2tNqTA6tLs6BJ0ugH
	 b4W0nq3cT/MbvzcMTxvgNsG9uHAjFCn/ddtlzu9kPYcLINt+/hnQ+eff3s6Ol2gW58
	 diEyOi8GQxbA3CGRodLniKDEzew6jiPiyP38HU5biEOOB+4zs4Zxsmj86kmUPcAPTF
	 xhgKRABVhSTRFE3gEglDF3UqUg3RPDaBZY1Q2iS2hOsC/G/2UHX+irMMzZrMEy+GUv
	 a6sDVjmLbCN3w==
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
Subject: [PATCH v3 8/9] perf tests data: Override injected build ids from a list
Date: Thu, 10 Dec 2026 14:04:48 -0300
Message-ID: <20261210170449.13260-9-acme@kernel.org>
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

Record without build ids, inject a table, and learn the workload's real
build id.  Then inject again with --known-build-ids reading the mapping
from a file and assert that the synthetic id replaces the real one.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 5b8a28012ffe927e..9ade93c4569fe3e6 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -363,6 +363,53 @@ test_inject_build_ids() {
 	echo "Inject build ids into a recording [Success]"
 }
 
+test_inject_known_build_ids() {
+	echo "Override injected build ids from a list"
+	local dir="${workdir}/known"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local plain="${dir}/plain.data"
+	local known="${dir}/known.data"
+	local list="${dir}/build-ids.txt"
+	# Use a synthetic 20 byte id, so matching it proves the mapping
+	# replaced the recorded build id even at full length.
+	local fake="0123456789abcdef0123456789abcdef01234567"
+	local real_id known_id
+
+	mkdir -p "${dir}" || { fail "known: cannot create ${dir}"; return; }
+
+	perf --buildid-dir "${cache}" record --no-buildid --no-buildid-mmap \
+		-o "${data}" -e task-clock:u -- perf test -w noploop 2>/dev/null ||
+		{ fail "known: perf record failed"; return; }
+
+	perf --buildid-dir "${cache}" inject --buildid-all -i "${data}" \
+		-o "${plain}" 2>/dev/null ||
+		{ fail "known: perf inject --buildid-all failed"; return; }
+
+	real_id=$(perf --buildid-dir "${cache}" buildid-list -i "${plain}" |
+		  buildid_for_path "${perf_bin}")
+	if [[ ! "${real_id}" =~ ^[0-9a-f]+$ ]]; then
+		fail "known: cannot resolve the real build id of ${perf_bin}"
+		return
+	fi
+
+	printf '%s %s\n' "${fake}" "${perf_bin}" > "${list}"
+
+	perf --buildid-dir "${cache}" inject --buildid-all \
+		--known-build-ids "file://${list}" -i "${data}" -o "${known}" \
+		2>/dev/null ||
+		{ fail "known: perf inject --known-build-ids failed"; return; }
+
+	known_id=$(perf --buildid-dir "${cache}" buildid-list -i "${known}" |
+		   buildid_for_path "${perf_bin}")
+	if [ "${known_id}" != "${fake}" ]; then
+		fail "known: ${perf_bin} has build id '${known_id}', not ${fake}"
+		return
+	fi
+
+	echo "Override injected build ids from a list [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -413,6 +460,7 @@ test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
 test_inject_build_ids
+test_inject_known_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


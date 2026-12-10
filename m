Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937617;
	b=h0Z/kVWZMi2Bio13tSKOOE6acVBw4q0+nf/gij+8RdUmGvxj13GIoAGarbBpbdsZm2Fo
	 LELvYqFc1qiWCfWzba0BgYL6YzqowCdX1rqPrD72eFx6ojmt2Tc+C/M0h6WT5R6DDP0zU
	 Fz/KxGkfFkfSFP23OYKGJz1DWvK53ekFjHINODJL511sigOTTSMAxKyE93D/Hqs4+MxFD
	 PwNJbt0Kj0CkD9j1Pc054SuWQ8uYDqGUTEzy9y1ZxSQsEKI9jmnvnl4g7Xe7URYjXwRow
	 PNEqEQY2wfcTJNQRk0uHFyowm5JWBHR/XAA9R9k0zaw80cJ1Ig3AoXUkrk7rCnzVj/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZB2cyovmK2b6Z4KlG0bV3jLevuSmTEJ8OsD0p9wCb0M=;
	b=ZaFo3eeuxQvpzkZ9Y9bdJq6icq8zfNHmvy0jPcE9125xl2XqKHparKxXadz6SQNkCshH
	 c6mpaUcb3XZo/5B0gKVi7/eqdG5KB/FGWXbkaiitmG3qLntBWnu53ymdGP9humFq8CDhR
	 1NK3B8UPHBzJIJYBQ4ihTqLZLIuLAzKdixLt25ksuv4tchmhnbL0jIXvrdF6m3kl9/7jf
	 aRcFd3/3I4PacOjSDrGkN+MUQ2JNCXdN2wEA+Y+GvfKXy4HX58pv47HBUuFVCbIQ66Ist
	 ZBJtz+rege13Z1HNqjGBYvFVcYfhq4/t3+CPKRS4Q4LRUdmPkjPSMTOMQTB1xuyCYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibJI5DZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4335606A338;
	Thu, 10 Dec 2026 21:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibJI5DZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF29E1F00A12;
	Thu, 10 Dec 2026 21:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937617;
	bh=ZB2cyovmK2b6Z4KlG0bV3jLevuSmTEJ8OsD0p9wCb0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ibJI5DZWJvpSDZSXt5yWsabH+pi1wuOW/QLrABTXDgb5kxbst7uBqusiqMOW1Rm+m
	 yWYVoj3HNt6/Hpr+nL1pQAMcJEFO94gjUmrV72ICBebno5HK5BNx5CeX1QhvpUuJV1
	 /gr58QSTpD7zG+P+9pc9C53B3MIvRxHXij80K9h4BllTcLzhcohwSiY6mQ8ELHkUKZ
	 qQnsrP+DvktMI6Q2LscNqYMzxb/XyN4f4XAhs0OFSn68QLgTAH5ZsWw+k2JglXUbQF
	 b1XT4x7f5m3EDfokPjR+elW9ND23exQR8RmccVmbch9wtYPd5PTQXDfch/AGdnB96s
	 Z9Or73d4vN3cg==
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
Subject: [PATCH v5 8/9] perf tests data: Override injected build ids from a list
Date: Thu, 10 Dec 2026 18:19:47 -0300
Message-ID: <20261210211948.40826-9-acme@kernel.org>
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
index 1d431ea8b86431c6..21fc20a2ba90228d 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -360,6 +360,53 @@ test_inject_build_ids() {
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
@@ -410,6 +457,7 @@ test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
 test_inject_build_ids
+test_inject_known_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


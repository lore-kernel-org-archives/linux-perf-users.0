Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692688;
	b=i3MH7RFoQW1wF3VbKZ9jPkyqsSnnDJ3lsPLvAsXNbtr57A9HnT8Hn/E3OxjfXUSYhAp9
	 FvXvVS2pqBAzulGRtl2tckbgXH4Q7BXc984tRbko7SldkPTm/JwkYyXT6vj+3T1RmjLaZ
	 TmCXQo7YpXmi7PqT3/5U/wLuktcO+LJhxWLZU+6O0CJfjYk7gPnayQnJ7AV0GyGn2Text
	 uG26iTHiiTv3/YFyOlyjggdbOrQ4h/WABQw2h93NZMoHOCaw1UBY30V3tVA1nPt83gqm6
	 7twKzvH9okhOcxj31aLubVLG3qJywVctd7SH2TXiA+u6v/gxpcItnnEEOlOIXP7M3uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DM/tJuOEzrrj8hbGFTzPkAnQikpbh2mXNTEnmmPbUSY=;
	b=f0Tr22JYfRo67TymuxX09xHS9v9kDkxr8vzogNZxXOeF4BtcpnoP36bB0Cq93Ru2TrQ7
	 3BTyZBgt7rtaOJCSfoTwAcIBaG+klzIhu7sfVYAu4NfA4ZZXuYUNOft7DcfQvLq+065fT
	 ItfqJ+DlZ1x2Yx+hO8dRCLAIHgAZOhBax/UuZXfUsM2wu/oLj+fLbJBsh9o/i4QmzcoQp
	 WdX5UVKcj9bC0VcZBrQWDXDauQ6o1hrTq/J3mjf2B67hPxQWrV+aAbqVUnvH8w0c+lPWF
	 UUa+1FNu0xfJn+w25a+RmIVtGDq22P8rTrnGDBbqJFTH/qGIIKJmeeLi7eKpdd0iuSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6nobmnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C201606A31D;
	Tue,  8 Dec 2026 01:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6nobmnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17F4C1F00936;
	Tue,  8 Dec 2026 01:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692688;
	bh=DM/tJuOEzrrj8hbGFTzPkAnQikpbh2mXNTEnmmPbUSY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q6nobmnDQjJO5Bc4FWAe+frJubiZsozrctIMAX3l5qWjLiasFcv97iWegTHQVLy0K
	 pfAwNtjXvxSeUjmNszDzqQoA/7pKkcbgtcSA5uufRGoejlucRmR0sXAnNgZ/3fuQ4q
	 GAaj37hGkli1YYYfQsPcqL/q0I2KHF7RD1hnD3aJkI5ArWbUe0SzIdZcY9Si0kUaeL
	 z7hFwQfHdTRpqJrx2SHhfBUUZBQYjgV6KnL6QumFIy/Hc7UNbqeR3Tlg6WC2MKg4db
	 j9hVgDu1/z2P43PLIApi+64z+oK0L5wAp8YDaBoXowrJaWvRQPUiGS3PBR5AKQFV4j
	 pONd7NXFO5/2g==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 7/8] perf tests data: Override injected build ids from a list
Date: Mon,  7 Dec 2026 22:17:42 -0300
Message-ID: <20261208011743.17148-8-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208011743.17148-1-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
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

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 63eafc63d4655cd5..c4a8ae3e3356c4ca 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -288,6 +288,54 @@ test_inject_build_ids() {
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
+	# Use a 10 byte id so the test does not depend on how longer ids in
+	# the list are truncated by --known-build-ids.  Matching it proves
+	# the mapping replaced the recorded 20 byte build id.
+	local fake="0123456789abcdef0123"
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
+		  awk -v p="${perf_bin}" '$2 == p { print $1 }')
+	if [[ ! "${real_id}" =~ ^[0-9a-f]{40}$ ]]; then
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
+		   awk -v p="${perf_bin}" '$2 == p { print $1 }')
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
@@ -338,6 +386,7 @@ test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
 test_inject_build_ids
+test_inject_known_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


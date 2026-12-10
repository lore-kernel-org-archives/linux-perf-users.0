Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922326;
	b=0GUQ9wkTZtil+Fw26NS5ZTAskte9BSC1Ah2MxGhZkz67ZaQh++nolB2JYv7iCucFujQZ
	 4SqZHLW6zSCRO5EnS/i+wLh4AUD44ZBlK/KeR9hTES/8WRF7pLXXvm8K6BD2pOWLzvR/Z
	 Qku68/0huW2dFFDJ8N+wvGKUifSdPxEOwuoHhtZeJ0Z7uv2nQnS57UwfdvbWStoWvK5b8
	 BgsrO2Mm+eaKZN6LDAUpUb48J9KMkYCEboaLakVdw/BKCsRReym9PafSVwPduX9qjZbYh
	 4QT6/cUJM7UMNykEGYurO6wD5mN1G91VT6e8On5td1x2OjGbIpMgwtZC4rKyECNvyyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bYQ8TtGo9TxC72tb9S2Iki4UMTLNTkaoj4/pDTwWx4I=;
	b=mGafIQndxQAzn/cmjusQByRHsM6RSjj54YU70AilOnsBUSfTOt9Cn0e0K91eYDzsklhq
	 mBiX4y71AZkmwhSx2EZpZnzQejHiXy14V6Om6BIILoh+npgdD4aCeGgi6MaxWjvR62ecC
	 2xTK3rdNikvuInafHgAF9eUa+98hL5En5AsrwQLvRD/EVjycjvQh0Egh77Ek5m9TsZMBJ
	 JjoRSM912Qgoc3Dt3YN3R1wKursJGqf+5XZAC6hnRbkUpLqFTQJZXKqwyVWSnZ+h2kWVP
	 g3kiS8rl9lDdw5+KXPkOaPlNGh2sSjFLIV4hTzjlgYVAFyYQoO2VCjg9DPas7cUf+Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqQX8QB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19E5606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqQX8QB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73011F0092B;
	Thu, 10 Dec 2026 17:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922326;
	bh=bYQ8TtGo9TxC72tb9S2Iki4UMTLNTkaoj4/pDTwWx4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SqQX8QB2Sq0eVNVoHNvBARqCQ54oAS2SRnr9kqTNZWkpOESoHVxzlWfYPuuZ8DYmS
	 jY0KmZXtXGHExHeiQjm5HeWDYBD9zqJs8bnHx1eKVdrkdvz6EcENnwEdYjpDVHql8J
	 qe1kObNbsUBdaR9njG3GtU7QN9GEYiXQDpmD9S9vaHQLHVvNUAxf534VjPfoiNqrfn
	 iD6KbyzHiHu6RF/cH1Bq0b1gKBkKURzYbRMhi7WZulb6XhrMf6TLny7d4jjxeiiH1F
	 AjL6DKGAti6JMF5oecyWMPXaR3gGLiWJAQ21HEUHIrQYjIZWkqhqQi5grDp+nuUn22
	 mGTroPKwTGG8A==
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
Subject: [PATCH v3 7/9] perf tests data: Inject build ids into a recording
Date: Thu, 10 Dec 2026 14:04:47 -0300
Message-ID: <20261210170449.13260-8-acme@kernel.org>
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

Record with --no-buildid --no-buildid-mmap so nothing in the file carries
a build id, then run perf inject -b.  Assert that the output has a build-id
table and that the workload's injected id matches the one in its ELF notes.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 67 +++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 8c4a34bd18b43d4e..5b8a28012ffe927e 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -297,6 +297,72 @@ test_buildid_list_kernel_maps() {
 	echo "Check buildid-list --kernel-maps [Success]"
 }
 
+test_inject_build_ids() {
+	echo "Inject build ids into a recording"
+	local dir="${workdir}/inject"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local inj="${dir}/inj.data"
+	local header in_id out_id real_id
+
+	mkdir -p "${dir}" || { fail "inject: cannot create ${dir}"; return; }
+
+	perf --buildid-dir "${cache}" record --no-buildid --no-buildid-mmap \
+		-o "${data}" -e task-clock:u -- perf test -w noploop 2>/dev/null ||
+		{ fail "inject: perf record failed"; return; }
+
+	header=$(perf report --header-only -i "${data}" 2>/dev/null) ||
+		{ fail "inject: perf report --header-only failed"; return; }
+	if ! printf '%s\n' "${header}" | grep -q 'missing features:.*BUILD_ID'; then
+		fail "inject: the recording unexpectedly has a build-id table"
+		return
+	fi
+
+	# The recording has no build id table, so its listing has the
+	# perf binary with an empty id column: listed, but with no id.
+	perf --buildid-dir "${cache}" buildid-list -i "${data}" \
+		> "${dir}/in.txt" ||
+		{ fail "inject: perf buildid-list failed"; return; }
+	has_path "${dir}/in.txt" "${perf_bin}" ||
+		{ fail "inject: ${perf_bin} is not listed in the recording"; return; }
+	in_id=$(buildid_for_path "${perf_bin}" < "${dir}/in.txt")
+	if [[ "${in_id}" =~ ^[0-9a-f]+$ ]]; then
+		fail "inject: ${perf_bin} already has a build id in the recording"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" inject -b -i "${data}" -o "${inj}" \
+		2>/dev/null ||
+		{ fail "inject: perf inject -b failed"; return; }
+
+	out_id=$(perf --buildid-dir "${cache}" buildid-list -i "${inj}" |
+		 buildid_for_path "${perf_bin}")
+	if [[ ! "${out_id}" =~ ^[0-9a-f]+$ ]]; then
+		fail "inject: ${perf_bin} has no build id in the output"
+		return
+	fi
+
+	header=$(perf report --header-only -i "${inj}" 2>/dev/null) ||
+		{ fail "inject: perf report --header-only failed"; return; }
+	if printf '%s\n' "${header}" | grep -q 'missing features:.*BUILD_ID'; then
+		fail "inject: the output has no build-id table"
+		return
+	fi
+
+	if command -v readelf >/dev/null; then
+		real_id=$(LC_ALL=C readelf -n "${perf_bin}" 2>/dev/null |
+			  awk '/Build ID:/ { print $3 }')
+		# perf reads at most BUILD_ID_SIZE (20) bytes of the note,
+		# so a longer id is truncated to 40 hex chars in the tables.
+		if [ -n "${real_id}" ] && [ "${out_id}" != "${real_id:0:40}" ]; then
+			fail "inject: ${out_id} does not match ${real_id}"
+			return
+		fi
+	fi
+
+	echo "Inject build ids into a recording [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -346,6 +412,7 @@ test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
+test_inject_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


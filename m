Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692686;
	b=nginWHo0m008vMfKPVZuwWDHGY2g9P8Piep5Ph2IVuia+Pq/UFmGLHM4YoBFxWNu6Apb
	 o0WlxIwrrRFxLNKsn7YCoQp077iczDYDlhhRcCQaGnor74RZ9+EgD307lO1FQ+mxUiZRh
	 KNpu1TVDAWuGKBn5JbGgGna3Jeim5tQskGytsG/+A1caWDlcjYfMg6eZR1Ywz64bcJo6B
	 rA24ft5LSGX+mbbEQn7Dup+jLVandUmR7gFpoWpDquQn0ykbsVv77a238jUCtvbhiHJOI
	 FkbGecUrRtClwTm+s8neVvkwgmVMuUEZaeFElRQFfw21V6WuqcPt08M9Zjdv4l3jixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/7vC3bmJocZU8aJNvR4sbB55ziCtxypxJE/kAw73aB8=;
	b=NLEwNLdds8kgC4eS93SSoJLBPiBAt0DpNwyKP90a7lQxzLdzVzClEY4bZQ1T0KL51XeB
	 JiAR50P/d8ZVu0QaVfO9HWBqgthOgsxsVchmae03W6uepo5dxNhSGjf/fJAarf36nf04M
	 CiMcVo71+BKQoTPH+U02+ED/UTnG++MR6dJdVkLTJ+GFYvDNNR6xXFNsITDS+EOo6XMQc
	 zR28r2t288O4jpFZ+gnsqP36L4hu1g0cXMqdCjDk7lH0K6QRynvycktegq5SLwWSxxZkm
	 ZUU2YHB3sH5e6ZFmKiE2ZOXyzYLm7VSH72IttXyW5U5s/rqxKYC/S4SHcvBpwKiAhkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFmox5K9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B2B606A334;
	Tue,  8 Dec 2026 01:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFmox5K9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601AE1F00A07;
	Tue,  8 Dec 2026 01:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692685;
	bh=/7vC3bmJocZU8aJNvR4sbB55ziCtxypxJE/kAw73aB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KFmox5K9lRN79b0idI/uaNofuRWTO1R7HNV4NrctQxTHbCdfT1ToSyXrGaVrrKIp7
	 pl4dBzRvOyR9zokqzB1DwqGCUr+4M8xUcp4Ya0ShcSW7R3MaUQEcHdfqqhbMvWanB/
	 75h74cMbjtrzwibZ4Pq/a3PWAsq7Ecnj3eTobmbbPUT1LmsiejNdv0XNZ6iNSbSJFV
	 Et67JxUMxMSgv9u74uXQPsA43xxsKL31wY+mySMKdx9soPz5bFjkAT5XmLtNJ0k71t
	 Vxa2mwBNlKeVfR9nT7JkkCJtHu0O9Q7g03Y0p/cZdNi6yg/IuunlfX5OMkgVjhFkBA
	 IImDbxpmR1gIA==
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
Subject: [PATCH v1 6/8] perf tests data: Inject build ids into a recording
Date: Mon,  7 Dec 2026 22:17:41 -0300
Message-ID: <20261208011743.17148-7-acme@kernel.org>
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

Record with --no-buildid --no-buildid-mmap so nothing in the file carries
a build id, then run perf inject -b.  Assert that the output has a build-id
table and that the workload's injected id matches the one in its ELF notes.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 61 +++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index d33a42abaa2353c8..63eafc63d4655cd5 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -228,6 +228,66 @@ test_buildid_list_kernel_maps() {
 	echo "Check buildid-list --kernel-maps [Success]"
 }
 
+test_inject_build_ids() {
+	echo "Inject build ids into a recording"
+	local dir="${workdir}/inject"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local inj="${dir}/inj.data"
+	local in_id out_id real_id
+
+	mkdir -p "${dir}" || { fail "inject: cannot create ${dir}"; return; }
+
+	perf --buildid-dir "${cache}" record --no-buildid --no-buildid-mmap \
+		-o "${data}" -e task-clock:u -- perf test -w noploop 2>/dev/null ||
+		{ fail "inject: perf record failed"; return; }
+
+	perf report --header-only -i "${data}" 2>/dev/null |
+		grep -q 'missing features:.*BUILD_ID' ||
+		{ fail "inject: the recording unexpectedly has a build-id table"; return; }
+
+	# Same build id lookup, from the recording's buildid-list, where the
+	# path is the last column.
+	in_id=$(perf --buildid-dir "${cache}" buildid-list -i "${data}" |
+		awk -v p="${perf_bin}" '$NF == p { print $1 }')
+	if [ -z "${in_id}" ]; then
+		fail "inject: ${perf_bin} is not listed in the recording"
+		return
+	fi
+	if [[ "${in_id}" =~ ^[0-9a-f]{40}$ ]]; then
+		fail "inject: ${perf_bin} already has a build id in the recording"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" inject -b -i "${data}" -o "${inj}" \
+		2>/dev/null ||
+		{ fail "inject: perf inject -b failed"; return; }
+
+	out_id=$(perf --buildid-dir "${cache}" buildid-list -i "${inj}" |
+		 awk -v p="${perf_bin}" '$2 == p { print $1 }')
+	if [[ ! "${out_id}" =~ ^[0-9a-f]{40}$ ]]; then
+		fail "inject: ${perf_bin} has no build id in the output"
+		return
+	fi
+
+	if perf report --header-only -i "${inj}" 2>/dev/null |
+	   grep -q 'missing features:.*BUILD_ID'; then
+		fail "inject: the output has no build-id table"
+		return
+	fi
+
+	if command -v readelf >/dev/null; then
+		real_id=$(readelf -n "${perf_bin}" 2>/dev/null |
+			  awk '/Build ID:/ { print $3 }')
+		if [ -n "${real_id}" ] && [ "${out_id}" != "${real_id}" ]; then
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
@@ -277,6 +337,7 @@ test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
+test_inject_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


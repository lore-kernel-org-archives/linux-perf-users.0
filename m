Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937614;
	b=Zav9DndDvKvwX+NxShgnOud29GLoMfvCNPazcf8+8DhdkE7+u9E+b9IW4hyjrc7K7wgv
	 U4t7xMgxMRFrwTl+hY9FMiaAl6v41g8PcXj3MrWTYJz+T8BsWBG4ktZjFxcoZPXXFG7kr
	 7VKfz3dyQn0kQhl8q6J8KQFVDZh8TZX/104XVrYlm50nysty+gpUpSEDeDAzFaCYAbybH
	 bgV+3xqIqfHYGMfKuuHxRCbgIORz1jDbrA0uQnA3M/CmH5u1V/c2kbzh+eFZ48ZwdRCu1
	 efxoITaUHCIVbyqsWpL6xSxCFwhhaVxvItH34sjd0ZDT9sZJy2V+m0CC3fvOrRCRpSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=suOY3t7KjJnow5bXGLJiot4Yb03tWYNO9zFqvY85C/E=;
	b=htAjQhcXySS4eGmdXLIQQhYlp2uK2rHxmbg1+jCY7xT8gNVKSVi+wT4vkO7os8CiUOQH
	 JSss3IPmEpIfb+BbF/KYIaUdhDmaA4NEWtN6LXhBUcT2aLBsA6dHf4V0oTGzNE0/9Tj2i
	 WmoydxeR7jyN99oMxGpivmVSAhsybQxIzivEjasg/dEj52Kw3TPuy3KEDLuJBgBnklKWE
	 9fWMvc6xqLcR3GBIaa2Wfigl3qilOLXDpK8D5Y9MsM58zqlF3ihfRSxoeICkhCFmWlWHn
	 kE7nYDbWSyATKUNZ/+jkQSpNsd0qqUdzVBu4LXTpP+BSERxMpzIyG6h63KytNIFPxGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fyx5swLJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC525606A31D;
	Thu, 10 Dec 2026 21:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fyx5swLJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B70C1F0092B;
	Thu, 10 Dec 2026 21:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937614;
	bh=suOY3t7KjJnow5bXGLJiot4Yb03tWYNO9zFqvY85C/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fyx5swLJLIlRxnoxTm/GUr/u5ThE0iqkjdy1wOd3x+VAva/Kt8Z7TubglyRuFFr71
	 bVcOYE8/9Rwkq6F7WvvUi5QjuOb0qyB5HGNzmnqo57dvZwqLlc8xK9Q/ZGopD6gZMm
	 9+/YnDSBAkODqClQuqPcoDc/g+iAukXk0jGky/rsmDVkubqSEi57ObFOzgg8O2DVs1
	 YVYa6PTGlXazbzGe16ruhbI81pL1EI28qVvxqPp5wafymkSfO4F/r/KoN+oCZD0Ujs
	 BqWIb+kPu+X00T5Kl9T6J//aP9xksf5da128CeMECMDG9gaxnZF775WDKF6MqN6L3u
	 xhfTKFnFwGMfw==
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
Subject: [PATCH v5 7/9] perf tests data: Inject build ids into a recording
Date: Thu, 10 Dec 2026 18:19:46 -0300
Message-ID: <20261210211948.40826-8-acme@kernel.org>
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
index bb8fbe6935511b77..1d431ea8b86431c6 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -294,6 +294,72 @@ test_buildid_list_kernel_maps() {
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
@@ -343,6 +409,7 @@ test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
+test_inject_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


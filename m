Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692680;
	b=kiypxacbF8exbpx7Kr+/yvjZBEs7kyJ/kdAXEfQ84Fqi9DHzjjZbWLCwSOHhysVu0tPR
	 6C3h4W8Yf8sOHZkXWydOA+mNOUxNZUbHWYiYGgSPsDVYQHGb6uTnRAfgw01B0jSAMvGcb
	 DJ7RpbizRfJNZIpw5oUNrOaORoKO8Zzk2RRlurqGnDHB6g4gH7JNOLimSVk/h7cQft4d2
	 h+KgcK/c78DlrMTLgkWB1p7h0q5URZMGqyj+k9WQAN9EwLSgP5np9sY0ArH+I0GZL6mVZ
	 ZPBVYwdxq9ZOXO98m2lIwdns16C+d+nqxz11P6a3ScPzl4yjo5CXAEYdzkO+Nrhv5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nv6WJVsOILk20yqASM6e2qCnNA50nkK7oZPibTHnlLw=;
	b=KPUSYkrJBcMOi9oTR8CfQVfJJhwzMDLtrpP8HifdZZJS3dFkhhicaHA1DpkrlQxfcQHQ
	 WyXgvo3sQPH+SyiCjNuHRIphEQpmDGojIN9Dt8dMzpf2H6jD/2tu26ToqTRM2HEOrD/L1
	 oDdRwsFTlw2cZX+JwnL6PPNMgD5ldHzEDljsd5wNgMd5sAjz09hcgjBNIhHinm3bbr3Ml
	 q8G6HDuAMeXNJbpjBVL6JR3yf4ieLTf0Vp+7SamjlJSPrniZdaV+82YYF2T8ivnjhqCTv
	 YUQSUbZTgItarSZ4HfUf+L2NldZ9DBIo43sDWIvwOFB8t88gRRTYtxExjZU3V4X3xrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDxe99S1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD48606A33C;
	Tue,  8 Dec 2026 01:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDxe99S1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF79F1F0092B;
	Tue,  8 Dec 2026 01:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692680;
	bh=nv6WJVsOILk20yqASM6e2qCnNA50nkK7oZPibTHnlLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fDxe99S1ouM0sqWYs0+MjIiqEwWLWy53sTF6Mg7QeLdUlUDb5Jr/Y4/FI3h9K/sTf
	 O7nhFOAObaWTYFAXwdrcoUw7kHI7ZHBaKwos4Oi8DfgWGff2iGhFuC0dZfKAoLEygN
	 BsZ7jtgUK+TylmEo2QdoumOkV1JIHMNtYhrXICP9R54+8ycMpIfcWzxTU/j5Hxep29
	 oerJOXufPrZXpwgryaOJTxHsDSoUH/RUGHsiZ2389earAUYbNOTScoTP0EEk24JXEp
	 NJr0zvsKNozHwlfb/CN+vf4xLLyldb22xT3olPapsnit1FlkaXWQhKleZUb0SgNPLN
	 UubxTUVkpjd8w==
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
Subject: [PATCH v1 4/8] perf tests data: Verify buildid-list with-hits filtering
Date: Mon,  7 Dec 2026 22:17:39 -0300
Message-ID: <20261208011743.17148-5-acme@kernel.org>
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

Inject a build-id table for every mapped DSO of a recording, then compare
perf buildid-list with and without --with-hits.  Assert that the workload
is listed with hits and that a DSO seen only in the mmap events is dropped
by the option.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 68 +++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 46fa843dc43e5a15..11dcf30422518123 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -27,6 +27,10 @@ fail() {
 	err=1
 }
 
+has_path() {
+	awk -v p="$2" '$2 == p { found = 1 } END { exit !found }' "$1"
+}
+
 perf_bin=$(readlink -f "$(command -v perf)") || {
 	echo "[Skip] perf not found"
 	cleanup
@@ -119,6 +123,69 @@ test_buildid_cache_purge_all() {
 	echo "Purge an isolated build-id cache [Success]"
 }
 
+test_buildid_list_hits() {
+	echo "Check buildid-list --with-hits filtering"
+	local dir="${workdir}/hits"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local inj="${dir}/inj.data"
+	local full="${dir}/full.txt"
+	local hits="${dir}/hits.txt"
+	local full_paths="${dir}/full.paths"
+	local hits_paths="${dir}/hits.paths"
+	local unhit="${dir}/unhit.txt"
+
+	mkdir -p "${dir}" || { fail "hits: cannot create ${dir}"; return; }
+
+	perf --buildid-dir "${cache}" record --no-buildid --no-buildid-mmap \
+		-o "${data}" -e task-clock:u -- perf test -w noploop 2>/dev/null ||
+		{ fail "hits: perf record failed"; return; }
+
+	# --buildid-all adds a build-id table for every mapped DSO, including
+	# the ones that were never sampled.
+	perf --buildid-dir "${cache}" inject --buildid-all -i "${data}" \
+		-o "${inj}" 2>/dev/null ||
+		{ fail "hits: perf inject --buildid-all failed"; return; }
+
+	perf --buildid-dir "${cache}" buildid-list -i "${inj}" > "${full}" ||
+		{ fail "hits: perf buildid-list failed"; return; }
+	perf --buildid-dir "${cache}" buildid-list -H -i "${inj}" > "${hits}" ||
+		{ fail "hits: perf buildid-list --with-hits failed"; return; }
+
+	has_path "${full}" "${perf_bin}" ||
+		{ fail "hits: ${perf_bin} not in the full list"; return; }
+	has_path "${hits}" "${perf_bin}" ||
+		{ fail "hits: ${perf_bin} not in the --with-hits list"; return; }
+
+	# comm -13 keeps the full-list paths that the --with-hits list does
+	# not have: mapped DSOs without samples.
+	awk '{ print $2 }' "${full}" | sort > "${full_paths}"
+	awk '{ print $2 }' "${hits}" | sort > "${hits_paths}"
+	comm -13 "${hits_paths}" "${full_paths}" > "${unhit}"
+	if [ ! -s "${unhit}" ]; then
+		fail "hits: no mapped DSO without samples"
+		return
+	fi
+
+	# comm -23 would keep hits-list paths absent from the full list:
+	# --with-hits must not invent entries.
+	if comm -23 "${hits_paths}" "${full_paths}" | grep -q .; then
+		fail "hits: --with-hits listed a DSO absent from the full list"
+		return
+	fi
+
+	# The build ids in the --with-hits listing must be the ones from
+	# the full listing.
+	awk '{ print $1, $2 }' "${full}" | sort > "${dir}/full.ids"
+	awk '{ print $1, $2 }' "${hits}" | sort > "${dir}/hits.ids"
+	if comm -23 "${dir}/hits.ids" "${dir}/full.ids" | grep -q .; then
+		fail "hits: --with-hits reported a different build id"
+		return
+	fi
+
+	echo "Check buildid-list --with-hits filtering [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -166,6 +233,7 @@ test_archive() {
 test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
+test_buildid_list_hits
 
 cleanup
 exit ${err}
-- 
2.56.0


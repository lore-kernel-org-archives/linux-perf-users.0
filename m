Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855343;
	b=JyG/Nks/F8HqYnodikjtssmuAdue4by2PlM8Y/6X6qj5IB3Df7/RXR3BcwcBM2qQbHkE
	 mw/PfI1HLxLeKEtqevEK3KvG3eNNrROBvQj9u3ivB9tABNGWGrJix30Buoa2Td3AedhBX
	 Id7UC54LBtjBawdo0IgHo8Jxbv14FFIXVncMVMgBIbMoNaj2T+OM4GsFKeqa6T8OMO5Iz
	 xw0hazz5GSIAiazg7O+gKrvDCaWPLk4e8HWRA6OWGIkvD6JRNg2/ZumimFWDq4AXe4l38
	 LovAbRWW5BvGXm0YKimRcX95Ruog+z1d+/1yXlghaWbVSajxBNsu1xaNyrB8TL5+/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1OLTczc+4uIQvsdQk5XveXI6ngTGms54LbW07ghS0yY=;
	b=3Si4Ro/7NnuheqxJDyVVynB9g02gfGbuGlMTkMnC+jCXqe00+cDJzDwgaJHI0z/w51ak
	 V03r7+6XlxWTdO9lnAoXrJeVXYObf7I97kN5e0GTWmIRauUY/aluT7jxHDn3Bm2IUpBbi
	 q5qKV7n4iiCX8+qtjOFgSpy1pk458ZUGnYLX+ffqICp4zDeyDzM+BMt8n0X1oPLFH8lcP
	 gRK/KdB/YYkRWijdF/4/Y61i26rx7M7zVVAv1hO1082feExoOg0mplFrt0UyyyntUHOut
	 fkhgkwY0zB/tIZJxwT2218N9bOjcczRFmqImlRDwhYQpHes1qczpsr5mP9bjGOJzMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pn8SS6+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A0F606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pn8SS6+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CD81F0092B;
	Wed,  9 Dec 2026 22:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855342;
	bh=1OLTczc+4uIQvsdQk5XveXI6ngTGms54LbW07ghS0yY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pn8SS6+Fox1It3wAPYFnPFyc4O2kQ00Cf18H6JEOPiI/T91uuFx1obBysBJUILddl
	 p6XAy8wTfyTFvHWWZOTeMBbrrpbF3B/SrxJNWP7d/TpMqxLKEkliRdu4txAhlEToZ3
	 nLr2WYA5ccr49GRlfWr502tTYjwdW3AQuyFYh5RuQzoP4NMcz/ciTUiKdGqiu5cfHB
	 SH/Z/3KiLjK1LClMenV9twVkSKmMWDzOlqVY7AKQEG3IaaM/tjIhvozU7Wvt+N6rim
	 2+4zAR8HAv7NmTjduef/lPldvng2m3C6qpSwwcOndwzh36ZefZ+uabw926TkEAxaXx
	 nZn6aLjFg3SlQ==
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
Subject: [PATCH v2 4/8] perf tests data: Verify buildid-list with-hits filtering
Date: Wed,  9 Dec 2026 19:28:34 -0300
Message-ID: <20261209222838.8086-5-acme@kernel.org>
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

Inject a build-id table for every mapped DSO of a recording, then compare
perf buildid-list with and without --with-hits.  Assert that the workload
is listed with hits and that a DSO seen only in the mmap events is dropped
by the option.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 79 +++++++++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 2b6ddcb76d1c599f..550670eaaf77214c 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -29,6 +29,10 @@ fail() {
 	err=1
 }
 
+has_path() {
+	awk -v p="$2" '$2 == p { found = 1 } END { exit !found }' "$1"
+}
+
 perf_bin=$(readlink -f "$(command -v perf)") || {
 	echo "[Skip] perf not found"
 	cleanup
@@ -131,6 +135,80 @@ test_buildid_cache_purge_all() {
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
+	# -H prints DSOs that were sampled but have no build id with the id
+	# column empty, i.e. a one field row; the injected table omits
+	# them, so the NF == 2 rows below are the ones with build ids.
+	# comm -13 keeps the full-list paths that the --with-hits list does
+	# not have: mapped DSOs without samples.
+	awk '{ print $2 }' "${full}" | sort > "${full_paths}"
+	awk 'NF == 2 { print $2 }' "${hits}" | sort > "${hits_paths}"
+
+	# With only one mapped DSO with a build id (a static build, no
+	# vDSO) nothing can be unhit; skip instead of failing.
+	if [ "$(wc -l < "${full_paths}")" -lt 2 ]; then
+		echo "[Skip] hits: only one mapped DSO with a build id"
+		return
+	fi
+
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
+	awk 'NF == 2 { print $1, $2 }' "${hits}" | sort > "${dir}/hits.ids"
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
@@ -178,6 +256,7 @@ test_archive() {
 test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
+test_buildid_list_hits
 
 cleanup
 exit ${err}
-- 
2.56.0


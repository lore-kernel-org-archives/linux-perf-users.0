Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922319;
	b=hNqCrfUHeruqsqVgYmunG+Zhvzt4t7VbpYieb2lOf55IqoC+eoPhJIwOFr1Vg4TxYY0P
	 nwn0MmYkYQar+Zx1sfS+KxmITBryDGo3RrnxUOIutOR9vVU+d1fdvm2fLznOn/k+xWpXr
	 CEMS2PUQDq6uirL688YeMCZB8U1Ml1HaAeU6C8rtXI7LwFU7L7MTfC3X2LsSs9IZy2gCj
	 upEcnvAIWyJ+gX9LtM6ydy797Ex3/jVzyaFzwBC+JhF/z0lq0nn2OjxwQ8WpPSX1dCzfy
	 se7eGqnLlj01Se+NU7j3KBZnhc5HKnSwwxwNy+mSv/2Nb3+xQhnKccaElZPCYucM+8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0xholtLsLQtys9ZAzQpKrzHtihqa4YrdHWk9O5GcESE=;
	b=L5Hyegvb2Bx1TK71UAK1VTA+xqwljwBb8fme66DVnLiRf0JwWUTX3ldohQrhuGeOMMZY
	 pvhJ6cSkKiI9YhhowZNaNL4H4gbdhdl1WYgQ8R4UMJ0c2z2Xnmh4JOm3r5kdytrFmkC4u
	 wWSoFzNO6Zty3ZHzcJH3Wu7wCy4R2Th021o/9HF2dC9qGaRlnF5SmDUQUe75t4pHGmCDm
	 Z6J5dNBxazYVS41mRhCFmO6fFmgkQ3hqYjPmmmDG3mbwhBSDGOT87NppQ96kWSb9tjXfc
	 g5Q60M7enAIVdsr0hU+4UaeRljoY17gqcq2V6xUz2l+msnaBi8xnZORZFARBotpGUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyYNQClE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B526606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyYNQClE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CB821F00936;
	Thu, 10 Dec 2026 17:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922319;
	bh=0xholtLsLQtys9ZAzQpKrzHtihqa4YrdHWk9O5GcESE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PyYNQClEfSPwIZY4KarmUpDVElDwpVP6qdrKkrgqV0xEQfc4vidgati40S803L6KU
	 +FV0PL+nh7IaGtcdFzVy1R0A+DrPH78gD4RjeQzI1Vt8fa5pWmck5gWmtv9pI//A76
	 uX1meBh1YoxOgxMiAu9Yqh4fC1tgiLsBQKXUPmaYeRc1HIStZEn7Z2rfV4ZXivjFFk
	 bsD7/Zv3diNikeTNERwDYiIPAWfag0nGngXSoyQT9Sw8DzjY2YeiMB1rVLrdyICN9s
	 Nww6sRGOj6N1cSqG0gKKXSkWHa0z3u5ijW5XkYtZjtePrjAaYa9/c5hWxvfvNxmO8k
	 aauNeRnRupPWg==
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
Subject: [PATCH v3 5/9] perf tests data: Verify buildid-list with-hits filtering
Date: Thu, 10 Dec 2026 14:04:45 -0300
Message-ID: <20261210170449.13260-6-acme@kernel.org>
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

Inject a build-id table for every mapped DSO of a recording, then compare
perf buildid-list with and without --with-hits.  Assert that the workload
is listed with hits and that a DSO seen only in the mmap events is dropped
by the option.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 110 ++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index ffc7afa86d9112f6..f0c7cef3a5c0bf17 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -40,6 +40,21 @@ buildid_for_path() {
 	'
 }
 
+has_path() {
+	awk -v p="$2" '
+		{
+			line = $0
+			if (line ~ /^ /)
+				sub(/^[[:space:]]+/, "", line)
+			else
+				sub(/^[^[:space:]]+[[:space:]]+/, "", line)
+			if (line == p)
+				found = 1
+		}
+		END { exit !found }
+	' "$1"
+}
+
 perf_bin=$(readlink -f "$(command -v perf)") || {
 	echo "[Skip] perf not found"
 	cleanup
@@ -142,6 +157,100 @@ test_buildid_cache_purge_all() {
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
+	# column empty, i.e. the row starts with spaces; the injected
+	# table omits them, so only rows starting with the id count below.
+	# Paths are the rest of the line after the id column, as they may
+	# contain spaces.
+	# comm -13 keeps the full-list paths that the --with-hits list does
+	# not have: mapped DSOs without samples.
+	awk '
+		{
+			line = $0
+			if (line ~ /^ /)
+				sub(/^[[:space:]]+/, "", line)
+			else
+				sub(/^[^[:space:]]+[[:space:]]+/, "", line)
+			print line
+		}
+	' "${full}" | sort > "${full_paths}"
+	awk '
+		/^ / { next }
+		{ sub(/^[^[:space:]]+[[:space:]]+/, ""); print }
+	' "${hits}" | sort > "${hits_paths}"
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
+	awk '
+		/^ / { next }
+		{ id = $1; sub(/^[^[:space:]]+[[:space:]]+/, ""); print id " " $0 }
+	' "${full}" | sort > "${dir}/full.ids"
+	awk '
+		/^ / { next }
+		{ id = $1; sub(/^[^[:space:]]+[[:space:]]+/, ""); print id " " $0 }
+	' "${hits}" | sort > "${dir}/hits.ids"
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
@@ -189,6 +298,7 @@ test_archive() {
 test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
+test_buildid_list_hits
 
 cleanup
 exit ${err}
-- 
2.56.0


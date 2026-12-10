Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937609;
	b=lruCyUKc8wqXrFCSS59wAfFDXRyj1E64vmNeLTku5VAyBDfGbVIJXn7zPvPwSWHEw1n9
	 7nfqw+82pQsHQBNBr62i6MQAwZfZHpeFZ4zU/XsI6FS1gMObMV4H8IW12IjLDOTbvbQXB
	 qJqEULVvAj1TLCQ087cw/Td1wKiNyqq2ezP6aYG/6kEbn1dfbR809jtHbVU3EK69Chaxt
	 SmCPamCakTUtktXEcm3vP3quRDofXZf8YQ/sBj1nNAS1DETVL7aZPgU7nPf/HkqkX1Vwd
	 AbbMdtTE5XRXqqV54EZS33Qy1BJx3TD7KlUthvxGDxhSbB0y6Q3+qNvBvxcpLyxI5hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fLQn+TVocgdbHc0gvVbxdH+4pAS/Wd1piVQo6nfySCM=;
	b=FAv4GJBCWPHM1vEpNObxKJROX2DkBr3u3+yUmz+aF/Pe6KK0bW2uPw32pe+1RQsfg2So
	 28myhsiH6FTl7yHXkpzBgqFDJD8d6x5Hg0D3Mph1of2X0FTAMApNTKoVAnhFozuJzLk4R
	 Qdgag/x6SeSThxiJzVMA3Ia3OKte8WCpe8f1bUFuOBq/IK7bx66wS9Qal1Ls6R2PBzSvO
	 vQ+cXDU1cRtUadvB0tjP/qlXHupvH5ke7u+rF0HXmsm9SoSuVa76YbYbygl7khPafst7u
	 /15OOxOrGq5WV4x5qfe3e7Nq+bV3YHX5JZOYAqtSBI8djcbqNKdG6FxQsvzBCEHsWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA5FjBWH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11442606A31D;
	Thu, 10 Dec 2026 21:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA5FjBWH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5251F00936;
	Thu, 10 Dec 2026 21:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937608;
	bh=fLQn+TVocgdbHc0gvVbxdH+4pAS/Wd1piVQo6nfySCM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PA5FjBWH8vYK+CaYW08fBFtX1DOdm7SEuxY9tQYBlutLwrDRCe/j+knZtm3V25arU
	 SJeSzpPIKQSqgT09hX2iTQtaXR7UkaBOUUZ03MbqywLBQYMF19wIc5ApEezEK9CC87
	 O9UGaFUEuEhZ6alGTE5f2JolIhSFZylpMtDGWpDgVa3BrOyh813t8EcNet+A7B5Qy2
	 9xi4LtRLuFJmrU8nLijZ3M0dIZQXQ7h7OYCzFFw7U30R1DaqdLE7aX5mbif1IGQ9V+
	 /aXp9vRrSRxWDuhTtHJ7inY+xTLC+JD2dY0UL3jFt0CH7Tn+Ao3oiiElz/zPNUk0+e
	 pXXhfI4jmzzrQ==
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
Subject: [PATCH v5 5/9] perf tests data: Verify buildid-list with-hits filtering
Date: Thu, 10 Dec 2026 18:19:44 -0300
Message-ID: <20261210211948.40826-6-acme@kernel.org>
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

Inject a build-id table for every mapped DSO of a recording, then compare
perf buildid-list with and without --with-hits.  Assert that the workload
is listed with hits and that a DSO seen only in the mmap events is dropped
by the option.  Require perf's row in both listings to carry a build id
and count only rows starting with an id in both listings, so a listing
without the injected table, or a --with-hits listing without build ids,
cannot pass vacuously.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 107 ++++++++++++++++++++++++
 1 file changed, 107 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index ffc7afa86d9112f6..97e3c6ad98943a3e 100755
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
@@ -142,6 +157,97 @@ test_buildid_cache_purge_all() {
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
+	[ -n "$(buildid_for_path "${perf_bin}" < "${full}")" ] ||
+		{ fail "hits: ${perf_bin} has no build id in the full list"; return; }
+	[ -n "$(buildid_for_path "${perf_bin}" < "${hits}")" ] ||
+		{ fail "hits: ${perf_bin} has no build id in the --with-hits list"; return; }
+
+	# Rows without a build id have the id column empty, i.e. they
+	# start with spaces; only rows starting with the id count below,
+	# in both listings.  Paths are the rest of the line after the id
+	# column, as they may contain spaces.
+	# comm -13 keeps the full-list paths that the --with-hits list does
+	# not have: mapped DSOs without samples.
+	awk '
+		/^ / { next }
+		{ sub(/^[^[:space:]]+[[:space:]]+/, ""); print }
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
@@ -189,6 +295,7 @@ test_archive() {
 test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
+test_buildid_list_hits
 
 cleanup
 exit ${err}
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937603;
	b=Zt4f6QPaLkp02Ev3KAiccqsO0KOplz+Hc9K9wDJOAYKqDYY47h53cnBl3+q8l592vSnv
	 2JEeSSzfRA2cEkXCHgcBxJZSR/IXkHTRZxXEb+9Dr0uV5tkWNdSGqI44DAXvJGSHYqbHB
	 A2Q2/fr+ukUblShQ3h82QQKKoLfR1iPxHbzefFUR4fzRmq74/cjVLsey1hfHqzFj4ohfk
	 IPNNSB4jvd5xCFXC6+c8qJWiBufsoQwWyl11T/+CUj38DU1DKllISlXXqLsAUJIH5WYGQ
	 ky+5B3TjqOmHecIQfz3LfCAO3c6R0JjlkBr29frX3wt/g+7+thrVUhYG9lTIu9aOlQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NwxryJ3vpon9/g+xK4CKdRwJ+TfnQpyF8UlAZsz5Tms=;
	b=I6IwA7PAqs9hsaEzwvqeBXOpqaUO03yEgoGIAOIHx2+147il8HvC0/jueR5f+spsYi9H
	 ikvN2GCSxKqUBpCsv9SFSaXFdoFx0izo1nib6UxcG3j7P25WBxyMUlS72s4rES5halHb/
	 1fOjQEYTDqr/mTeEq+RHCL9TpGmzB2vUMnS4V6zWyCIBLDIBddAz7aKnSog2T76npvq5O
	 66V615XLSBjrRw1khSaO/11Qd4uae0sEUygP0ywcWFs5d4g10EFfnGzTB9Uo7shuUI5yR
	 eKuEUv12WNWftx/5g/J5+olPWO1YKxcVTXAKdjhmjv8S5JliRwyAinhwAOc9JneSg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8gw5lG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A52606A684;
	Thu, 10 Dec 2026 21:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8gw5lG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E4F71F0092B;
	Thu, 10 Dec 2026 21:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937603;
	bh=NwxryJ3vpon9/g+xK4CKdRwJ+TfnQpyF8UlAZsz5Tms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8gw5lG1/017SeayRdB9bptXuIvsE/V7CSUSnB6zZflAsZNxYdlTpT5MzvAY6WCn7
	 uL3pgSuO84kaLNF0a7OvZzSNOSZyBDD+1xoKMc/lZoZ2uJfU/rD2zdYovdPWagFRp+
	 DMW8yFCr+9KWUwNwyTw0P5kTOGI82cfCvmGfcswDoDewA0t0zNcAZ4OitVsJ0BRepz
	 Zwm3xn3RWcu4fwYhQniA9AKSNTPAap+PhkVikQft0oasMVGbSF2z/yNs6l72N0Blno
	 /6o4c/UDGHzphSNnoEMgnpmgctMfmL78H0OJp9aKeJVgThSjaNDlaPj9oJdhU1n1+F
	 IqOTtQ7O7fJzg==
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
Subject: [PATCH v5 3/9] perf tests data: Check build-id cache missing entries
Date: Thu, 10 Dec 2026 18:19:42 -0300
Message-ID: <20261210211948.40826-4-acme@kernel.org>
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

Record a workload with --no-buildid-mmap so the build ids only live in the
data file's table, then run perf buildid-cache --missing against an empty
private cache.  Assert that the workload build id is reported, add the
binary, and assert that it is no longer listed.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index a4778852bc443f8d..829315856da2c43e 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -60,6 +60,54 @@ if ! perf test -w noploop >/dev/null 2>&1; then
 	exit 2
 fi
 
+test_buildid_cache_missing() {
+	echo "Check build-id cache missing entries"
+	local dir="${workdir}/missing"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local missing="${dir}/missing.txt"
+	local id
+
+	mkdir -p "${dir}" || { fail "missing: cannot create ${dir}"; return; }
+
+	# --no-buildid-mmap keeps build ids out of the mmap events, so the
+	# data file needs the build-id table that -N skips caching.
+	perf --buildid-dir "${cache}" record -N --no-buildid-mmap --buildid-all \
+		-o "${data}" -e task-clock:u -- perf test -w noploop 2>/dev/null ||
+		{ fail "missing: perf record failed"; return; }
+
+	# The build id column of the row whose path is the perf binary.
+	id=$(perf --buildid-dir "${cache}" buildid-list -i "${data}" |
+	     buildid_for_path "${perf_bin}")
+	if [ -z "${id}" ]; then
+		fail "missing: no build id for ${perf_bin} in ${data}"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" buildid-cache --missing "${data}" \
+		> "${missing}" 2>/dev/null ||
+		{ fail "missing: perf buildid-cache --missing failed"; return; }
+
+	# The build-id column is printed %-40s, so shorter ids are padded
+	# and the row is matched by its first field, not the raw line.
+	awk -v id="${id}" '$1 == id' "${missing}" | grep -q . ||
+		{ fail "missing: ${id} ${perf_bin} not reported"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache -a "${perf_bin}" ||
+		{ fail "missing: cannot add ${perf_bin} to the cache"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache --missing "${data}" \
+		> "${missing}" 2>/dev/null ||
+		{ fail "missing: perf buildid-cache --missing failed after add"; return; }
+
+	if awk -v id="${id}" '$1 == id' "${missing}" | grep -q .; then
+		fail "missing: ${id} still reported after adding ${perf_bin}"
+		return
+	fi
+
+	echo "Check build-id cache missing entries [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -105,6 +153,7 @@ test_archive() {
 }
 
 test_archive
+test_buildid_cache_missing
 
 cleanup
 exit ${err}
-- 
2.56.0


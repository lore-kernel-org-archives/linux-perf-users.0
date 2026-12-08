Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692675;
	b=hhWP5bm/fNsDMlXhsZC+jItQ9cblNtWVv8M96z4YZhrqDsk9xwmf2w2mp8Bn0yMqpCKW
	 THcFMIL8FosipXYKQxVeF50WBIRGJVsx29Oow7mdlhv0OMjw83gLKH91IhUQTaRGk/rrr
	 8h/HUje09+NQDNz3o1mjrbkv7A3CG/VudX5atoyHCyYoRJyTH+rs6jdQk69ux6xKaTRj1
	 lPJKHxTuN/s4tVoDh/z3wJfbHb44Cwzuqz/nZwzH8hLGOUugpk74fCjjV1FeO9132I+no
	 u7e9esOugVSkftEH2oaEQw7H+xJjnS37YXuHhfKnPBQ+FpP+GDGFWMUc4b6fQ5Ekziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+/jlpbIRBjf9XQ71StufgLaXNVajjkLDrGv35gylABQ=;
	b=fQzoOpT7cbVXvEzBXbmtBRGRLveuGaKlvkDQ+/vDL+9oBYOCWkVUs4wn0M2jIMFxjVEQ
	 7UXHNgOH6QEVQDC01DVRdUNklstui/+Q4IbX2Gz6iyNqbVmsTMkC7HVlb9DuNtx4zM+x2
	 kaSozRwX5NF6c8EGNh/wry4ovO9qNDNsQLc5vjLw4LyMRwtlTrpudIs/MKMNlP0B2Ve7i
	 iVtZxfCYSz7g42h8iIN9tveWd9cuiOJl91XZWfBa+8G331gK8tYdzcc6N59/LOCcxjqhz
	 XY8mzfMb+baC8fIBAFQgJD7rppzw0L2W9UN3VReEL8dOv4UlpjupqA+AZVx8K4HsxXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw0waggW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17104606A68C;
	Tue,  8 Dec 2026 01:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw0waggW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2AC1F00A10;
	Tue,  8 Dec 2026 01:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692674;
	bh=+/jlpbIRBjf9XQ71StufgLaXNVajjkLDrGv35gylABQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kw0waggWgIQw6wqJGkVlpvPfVqBTTLEG0bebbdur4El02GWxoFyRAARgwyEehYocW
	 UEkF/TwzpA1zG92AC917H1QmgtZk9iooMkaSTdyP9gPnZ17k1tHVlZ3LzFgKKPW+/m
	 GBld02V59j5wEow/VziE4GQ1rMMFOKMEWvgUdtYnJLIgM2uiEkfdOgMTZXGc870+Bm
	 66OlV+qyEAGO8gjYBtVZD3I28MmIZonGMoNaVtPAKZvrUs+MHUazIySZUQfCkjrxck
	 qLcXaSCGtAmI9dSOzeQdz3F/5ecXX8+7DYxGYxMHHywlZOfrvlu1rxvzR1A9Vu6AqV
	 1eATbPd/Lh6EQ==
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
Subject: [PATCH v1 2/8] perf tests data: Check build-id cache missing entries
Date: Mon,  7 Dec 2026 22:17:37 -0300
Message-ID: <20261208011743.17148-3-acme@kernel.org>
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

Record a workload with --no-buildid-mmap so the build ids only live in the
data file's table, then run perf buildid-cache --missing against an empty
private cache.  Assert that the workload build id is reported, add the
binary, and assert that it is no longer listed.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 47 +++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index beaa2fe8eedde657..11cd065d04e99bb8 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -39,6 +39,52 @@ if ! perf test -w noploop >/dev/null 2>&1; then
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
+	     awk -v p="${perf_bin}" '$2 == p { print $1 }')
+	if [ -z "${id}" ]; then
+		fail "missing: no build id for ${perf_bin} in ${data}"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" buildid-cache --missing "${data}" \
+		> "${missing}" 2>/dev/null ||
+		{ fail "missing: perf buildid-cache --missing failed"; return; }
+
+	grep -Fq "${id} ${perf_bin}" "${missing}" ||
+		{ fail "missing: ${id} ${perf_bin} not reported"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache -a "${perf_bin}" ||
+		{ fail "missing: cannot add ${perf_bin} to the cache"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache --missing "${data}" \
+		> "${missing}" 2>/dev/null ||
+		{ fail "missing: perf buildid-cache --missing failed after add"; return; }
+
+	if grep -Fq "${id} ${perf_bin}" "${missing}"; then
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
@@ -84,6 +130,7 @@ test_archive() {
 }
 
 test_archive
+test_buildid_cache_missing
 
 cleanup
 exit ${err}
-- 
2.56.0


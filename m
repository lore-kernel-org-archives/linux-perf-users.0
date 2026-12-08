Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692677;
	b=Cru+Lru/EoVGf3+XKsDchrgh5XX4wqUy4UOPC1N2aoJWr7Kt2RPti70gC22CW87O4neK
	 3/KEHlZtawgWtzCd+VtFVPdNJMZs8WJvQq6QpR5g1UuwTo7XiPE38beJmsIKU0RUBVIA6
	 qYz4qXK2sWbariNBTUD2hbDOPi8Fk5A9pk3EamJ4Ccoc7ch/pZCqJkaiAR9PTNCBSOex/
	 pnTXR7YfofbMZxXWyFslcxZXOCrGBbQuoB1fw8QIKVf5ihx6uXnTNNkApVYE7c2D9NdRs
	 lAHZtLl6aV7WUD/bs827qnRrGVMzcn+BEHGSWklz9QgGaXU76hbFs8xtTo3GeNuPvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZzPCUc6KZuURoMs6DFgEnxCW+u/zb6B3dLG8zdPiVsY=;
	b=41vrRcylTMxMP2lEg59GzGiZnE9b3QFYy2LFRW2jYwuPEBOHuwS0N8yyA/WBOk7LrDmH
	 elg9mYMn1DePzD2VzjodRufiEUP47AMmVWhcaHiAX33xXz2II6K3EUUPo4IH8ZmfX+xCy
	 ZfEgw38A8dEKDJUdZ2qEsQTHs7BTb3qZF9XnxjpeFAgEpxMfBLuyrAYzl1enJZ/K6JKdm
	 Q77weyH1XVBgBqNzivD+/mR063pzkcGlpC8VMdS31ybEX2n5+A7c5S3r9kiwaWzfuzPq/
	 8rMExot7NsUk9wZbWE/NwzBnLb7k+G2ZcqriFlpEdzctXQco9NgGmIdWR1uCHdNgLRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvzgR6IV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F0A606A33B;
	Tue,  8 Dec 2026 01:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvzgR6IV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 434081F00936;
	Tue,  8 Dec 2026 01:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692677;
	bh=ZzPCUc6KZuURoMs6DFgEnxCW+u/zb6B3dLG8zdPiVsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VvzgR6IVoISp7ha9Z/CjJKzLclMwSN2ITejHsm6WQDEQQ3AnELWfvLNg8+UUnFGW2
	 az2eVHZAsaLZdZKTOdPnPL53T5jyY8O6W5KCk+YpgAq6tn8cjrsUsshdS4C0YAHbV/
	 UJJZeVWX0pwkS0DWdOZohcgWRi8YtgZq1lVanR7EpKZPrZlMHNbQrwnC5+Ggvux26b
	 CjFQJ7uaB7nxpZfZsMEAQoRp7XZXisc1CtZmdjSeuY0PFW25XXfiSrSs4C+3WA7uTf
	 /SqsBC9/sxX2JH/90J85ziIiX8vZqAndN7TfKNjwedrTCJ0EOFLV608TA8gj9HAYjK
	 oYKBTL6taGz4A==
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
Subject: [PATCH v1 3/8] perf tests data: Purge an isolated build-id cache
Date: Mon,  7 Dec 2026 22:17:38 -0300
Message-ID: <20261208011743.17148-4-acme@kernel.org>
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

Add the perf binary to a private build-id cache, list it, then run
perf buildid-cache --purge-all.  Assert that the cache listing is empty
afterwards.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 11cd065d04e99bb8..46fa843dc43e5a15 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -85,6 +85,40 @@ test_buildid_cache_missing() {
 	echo "Check build-id cache missing entries [Success]"
 }
 
+test_buildid_cache_purge_all() {
+	echo "Purge an isolated build-id cache"
+	local dir="${workdir}/purge"
+	local cache="${dir}/cache"
+	local list="${dir}/list.txt"
+	local id
+
+	mkdir -p "${dir}" || { fail "purge: cannot create ${dir}"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache -a "${perf_bin}" ||
+		{ fail "purge: cannot add ${perf_bin} to the cache"; return; }
+
+	id=$(perf --buildid-dir "${cache}" buildid-cache -l |
+	     awk -v p="${perf_bin}" '$2 == p { print $1 }')
+	if [ -z "${id}" ]; then
+		fail "purge: ${perf_bin} is not in the cache"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" buildid-cache -P ||
+		{ fail "purge: perf buildid-cache --purge-all failed"; return; }
+
+	perf --buildid-dir "${cache}" buildid-cache -l > "${list}" 2>/dev/null ||
+		{ fail "purge: cannot list the cache after the purge"; return; }
+
+	if [ -s "${list}" ]; then
+		fail "purge: the cache is not empty after --purge-all"
+		head -5 "${list}"
+		return
+	fi
+
+	echo "Purge an isolated build-id cache [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -131,6 +165,7 @@ test_archive() {
 
 test_archive
 test_buildid_cache_missing
+test_buildid_cache_purge_all
 
 cleanup
 exit ${err}
-- 
2.56.0


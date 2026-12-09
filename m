Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855339;
	b=z41zH512B/6BKdmk4VV1KHGXc8ZezpJL0aCWPzZ2tFRlWPRgvCFJjbSKcm77LuZ6f6Li
	 J90D8Sz8vuink1u5qf8jVCdgtc0SekOI1JR7lk1nLhPAkxcEFgeEc3J1F8gHE/ewT46WE
	 l1B+6SqamIS5EhXwxWoBcB+RzCtnCKxRHLZxskV5qPxaCidV+kwzpMnuC27MjYBnSFMpl
	 TRKl592p+Cjf4boaZ+eAs0YqGhPhbdlOIXv3BRplmoh2Oblpajl14safRAxkfx+uXHsdy
	 iqmMeQdxgwd37BFgEHqibaFrZpJK43IFTs8ppm8Y3p7F6XmKcbVZXOQhh+p57O/HeYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1h10B7TbqNMhQLhn+OV7AzBm696YW9Xg9qcDtecrdAU=;
	b=Gf7F92RY5yeqC7Kv+b6xnW/iuMOLR7Ue0TQOqNRmnCyReW088h80PCdjasLAyVcYiN1s
	 iwF4xB4UA+2CEXD/odYfOoY8TzsFCj1gEMiir6XolcxWHwuZVVWAogKoWLfcvnIApLvRV
	 MpwjH+ImH+97H3Ubm7cXsqKE0BwbEb5NWr9JxBXsrNKNBkseAoFPbJZXpvVDo3zUM28mM
	 YreAiLRFfUXe6S9E36X7TQqRvl3jH6ttvbG+XJuAn2pq6LeBkstkL2e0/YBeipJUfTXAT
	 n5Z7w90f+Kp8+Vy+zOJoT9C0KrAi6pxv+SU5+xcGhJycA1PKUf6CubksaLlzmXRMAag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEadp9YR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEA1606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEadp9YR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23B31F00A07;
	Wed,  9 Dec 2026 22:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855339;
	bh=1h10B7TbqNMhQLhn+OV7AzBm696YW9Xg9qcDtecrdAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lEadp9YR8QzV+0o9eXQAfWfeu84Clgsbo91AYUby85nXMDHEnZSO4JERUhVuAXIJW
	 1txNKB9pXiox8bz+Pjz7775jW35efahP7UfE7uG2J51KFV0+FfJpnUmznXgqZYebo2
	 Sp4aXX1t5DF2yJFg9O9LG8EEh9Ko/OfhMDe7nilYKCkE3eK0BEtb+HKy/FzMWqjdr8
	 4Yb14+6cV/QpkjldgpX4ipqeOX2LgPPLX9vR9gHP1TGiYSGGPKSPckqyAXY4ZkbKQG
	 VCyRxfszlCKUtv1PghzNFbMQ2SN4v2I/m1s4lMmh7f6YqUM5cTjq02N8+IuUmaiaMn
	 62mTaRqa1PREA==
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
Subject: [PATCH v2 3/8] perf tests data: Purge an isolated build-id cache
Date: Wed,  9 Dec 2026 19:28:33 -0300
Message-ID: <20261209222838.8086-4-acme@kernel.org>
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

Add the perf binary to a private build-id cache, list it, then run
perf buildid-cache --purge-all.  Assert that the cache listing is empty
afterwards.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index ad4f847001678721..2b6ddcb76d1c599f 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -97,6 +97,40 @@ test_buildid_cache_missing() {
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
@@ -143,6 +177,7 @@ test_archive() {
 
 test_archive
 test_buildid_cache_missing
+test_buildid_cache_purge_all
 
 cleanup
 exit ${err}
-- 
2.56.0


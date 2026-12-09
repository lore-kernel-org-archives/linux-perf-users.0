Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855349;
	b=bG5IQpArikUzTkTyQsqkBM547SJ4Lwg9MJ/cGEIDZH4cbTW2PhIZz4EuOskDeikIibFd
	 fpkLOPLbjBwt08zppEDY0AF50rb2EkbkgeOShxWPb0+PQUKOVsjPxSiQU6pPl5jWnpLcv
	 ltzoxLnnpesRxSuZGrnm+P2g0W/I+mEQ5DyVOu/uTuyPRJA/ErsLzhhqV55EDhDcD9bxO
	 W4zM/+MW9bvz+w8EBqslDpyWVNWFZAqxiw3oEvvseYln/SSnXCN8swIUIiNmm+T8i3DqG
	 Z981aQpMkSEydr2YBg+MeiXjdu6tcgtI1aZzo9N8aIp2k0c6WZ4Kp6lJwRk0vB41VaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gCaaLTmwF4ho8h87ewnBtwGnS3zz45FUFE6+oDULJEc=;
	b=4hf8K0j0aoGDEs+mPbyz4VbmWy33bs46JRrxD4Wjtg/4x3amVKrfhqCeUlGKxZS5RFH7
	 obX4FPLbDjpi6T9HTT3WGBrEdv7SWjfaQBTXlTfFCFvbr+xofw3OaCnHPnqB/B9e3V7QQ
	 ulKm+nGaVgp3acpf3TXDDJibvLVEGhU/PEpf6MKdBLpUSoMkNS3Zxaa2/Pm/jQuWMatEB
	 GiR0bbHbNUfU7yo7NpvycocUKNB58D0XMq4DoFHtkfDNZzcrZXJ+kqgVuKrkvg4buqtNr
	 poi9pzAa52/z1Cyiq0X73Up3C+CIEfYDq5HNCYNnP+lXEXjR17cha6kigb8Gdduqywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUbSfRdY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79BC606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUbSfRdY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 963191F00A11;
	Wed,  9 Dec 2026 22:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855349;
	bh=gCaaLTmwF4ho8h87ewnBtwGnS3zz45FUFE6+oDULJEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hUbSfRdY0JS6GarZTsK81DGgSZ8ONQz0kWz9gJ9wgcaeJPZ9a+XurCeqMPZXWyFSe
	 QUVXJ+gMKtXgsLD7dQ5Z46s8+kj4a/WmPKshqLEGfAxuUIemoDh80g6cRYL6MPwww/
	 gl3RFYhofZZxiiMyft5iY9sN+mVgCONdLHHRVnSN8aEGEm9VJjgmIRII2vkmJCcFsc
	 xmTasr1ksQDVCWZnvzNtjXHaY6i2cjSO2SkWO72jahouzzpNpo+BMse7c4AjnPEyQK
	 6o/8S82V47pH2s2qJUicwwa8Q7umDUq4XInLZZ5RThHdtj3YEU/G3Pbyz4zh5Yqsa7
	 dQF2jDBcmNdHg==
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
Subject: [PATCH v2 6/8] perf tests data: Inject build ids into a recording
Date: Wed,  9 Dec 2026 19:28:36 -0300
Message-ID: <20261209222838.8086-7-acme@kernel.org>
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

Record with --no-buildid --no-buildid-mmap so nothing in the file carries
a build id, then run perf inject -b.  Assert that the output has a build-id
table and that the workload's injected id matches the one in its ELF notes.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 68 +++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 2336de3bfcfe581d..7b3494bcdcfb5e40 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -255,6 +255,73 @@ test_buildid_list_kernel_maps() {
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
+	# Same build id lookup, from the recording's buildid-list, where the
+	# path is the last column.
+	in_id=$(perf --buildid-dir "${cache}" buildid-list -i "${data}" |
+		awk -v p="${perf_bin}" '$NF == p { print $1 }')
+	if [ -z "${in_id}" ]; then
+		fail "inject: ${perf_bin} is not listed in the recording"
+		return
+	fi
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
+		 awk -v p="${perf_bin}" '$2 == p { print $1 }')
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
+		real_id=$(readelf -n "${perf_bin}" 2>/dev/null |
+			  awk '/Build ID:/ { print $3 }')
+		# perf reads at most BUILD_ID_SIZE bytes of the note, so a
+		# longer id is printed in full by readelf and truncated in
+		# the tables.
+		if [ -n "${real_id}" ] && [[ "${real_id}" != "${out_id}"* ]]; then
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
@@ -304,6 +371,7 @@ test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
+test_inject_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


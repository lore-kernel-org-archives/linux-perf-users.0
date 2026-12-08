Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692691;
	b=ZAMLLYC6uXjOBWudZYt2EQPharLDdHEysVNIVPS5mQ3KTb6BEkzi5kPFRzfhJMRFd5Jj
	 r0uf/C1M6f0D/s01vll2GNI/187WsCnSHxbq3m/GYR4we9Gvpyzkl+mWoFCrr9Nt2QdzF
	 phT51MVoAcPOkMmSMVRlPG0d+NCHBdNDfa9aravgLYXw8y2s4E6qVsavuZTNbqlYA0apy
	 BvfDpz4a0bteV/NH5qWG3FKaRz9NCivi5cK5AijoR7YQXIzbk6HZ7NmsDWOsJEQ8Wj4yl
	 0Ad2XyYkIcHgU/GzCuEh/J7dFnjp4Ya0gmn3OmmgxKFSkLjTOJ0ogcltaLopMEXjZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f2ROtoG24lT2YBqE6eCGf0dPEh+E6vfCYHGyFrpz2yw=;
	b=4iSRuXL168aMrGccJobinfXH9k6WVoZ/tweHZoswlXedlPHmn6F44qtNT0RQrBJADPxD
	 1kY3gu1CWf+60/Tzjhpdmmv0tjB7EyVmSgDGJvlu0lwSSgk2qD5vxgLqf51msWJp5T38O
	 FI+jNvXRreY6VkIEx+meelJYtkDnnPYNLOndV3qwuyuySH/QGriQY6zcX6wxg+WKfXT6F
	 cK3/B5QQ9ksBxJjKZDuaeRG7o2UODwKpaMJrgnZek9ABXwsK8MTeO0lCG+wjCA8Wphz5D
	 JncjXUTB00m7gHNo7tKGsTZVznT1VpcsTI/YWpwUkNkjTFT6eTpCMJNr7t79cjjv2LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvF5brBN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B088606A33F;
	Tue,  8 Dec 2026 01:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvF5brBN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21211F00936;
	Tue,  8 Dec 2026 01:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692691;
	bh=f2ROtoG24lT2YBqE6eCGf0dPEh+E6vfCYHGyFrpz2yw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dvF5brBNqgw9W4nntCbsMVUfzmoVjf05LVV5M5J7Ux8g/NKrXTTZWrJCdjlYuttCu
	 h2orTm4Cmm9cIItCYd2Wi4i2xZgVTZS9FaN//qSlKzpQreEe9frnqco3LVBnbodVNW
	 xUNp2kCIBrZHXvuy0VtmHSxRa9Qqxx8gkLddOHI7+KC0DM7T5pX1IUiOb+xE7AfJWG
	 kwcFA0DBcWiQONVwsbkIfgb/CR2lKH9uT/6LfC1ooXDbgbUiiHb53NibUFesKiSM5x
	 Ub7dy1N8rXPAOvnr1HZ/J98goRfkvbCyiGNNSvtf65XS0LZ6IjFhwExfQd+NU+O/ei
	 v7ad7NCwvV5yw==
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
Subject: [PATCH v1 8/8] perf tests data: Check perf list options
Date: Mon,  7 Dec 2026 22:17:43 -0300
Message-ID: <20261208011743.17148-9-acme@kernel.org>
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

Verify that --unit restricts the listing to the events of one PMU, that
--details prints event encodings the default listing omits, and that
--deprecated is a superset of the default listing.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 68 +++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index c4a8ae3e3356c4ca..cc893673af973ade 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -336,6 +336,73 @@ test_inject_known_build_ids() {
 	echo "Override injected build ids from a list [Success]"
 }
 
+test_list_options() {
+	echo "Check perf list options"
+	local dir="${workdir}/list"
+	local plain="${dir}/plain.txt"
+	local unit="${dir}/unit.txt"
+	local details="${dir}/details.txt"
+	local deprecated="${dir}/deprecated.txt"
+
+	mkdir -p "${dir}" || { fail "list: cannot create ${dir}"; return; }
+
+	if ! perf list > "${plain}" 2>/dev/null || [ ! -s "${plain}" ]; then
+		echo "[Skip] list: perf list produced no events"
+		return
+	fi
+
+	# --unit lists a single PMU.  The software PMU is part of perf, so
+	# it is available on every architecture.
+	if ! perf list --unit software > "${unit}" 2>/dev/null; then
+		fail "list: perf list --unit software failed"
+		return
+	fi
+	if ! grep -qx '  task-clock' "${unit}"; then
+		fail "list: task-clock is not listed for the software PMU"
+		return
+	fi
+	if grep 'Unit: ' "${unit}" | grep -qv 'Unit: software'; then
+		fail "list: --unit software printed an event from another unit"
+		return
+	fi
+
+	# --details prints the encoding used internally by each event, which
+	# the default listing does not show.  task-clock is a software event
+	# built into perf, so its encoding is seen on every architecture.
+	perf list --details > "${details}" 2>/dev/null ||
+		{ fail "list: perf list --details failed"; return; }
+
+	if ! grep -qx '        software/config=1/' "${details}"; then
+		fail "list: --details did not print the task-clock encoding"
+		return
+	fi
+	if grep -qF '        software/config=1/' "${plain}"; then
+		fail "list: the default listing printed event details"
+		return
+	fi
+	if ! grep -qx '  task-clock' "${plain}"; then
+		fail "list: task-clock is missing from the default listing"
+		return
+	fi
+
+	# --deprecated adds the events hidden from the default listing.
+	perf list --deprecated > "${deprecated}" 2>/dev/null ||
+		{ fail "list: perf list --deprecated failed"; return; }
+
+	sed '/^$/d' "${plain}" | sort > "${dir}/plain.sorted"
+	sed '/^$/d' "${deprecated}" | sort > "${dir}/deprecated.sorted"
+
+	if comm -23 "${dir}/plain.sorted" "${dir}/deprecated.sorted" | grep -q .; then
+		fail "list: --deprecated lost events from the default listing"
+		return
+	fi
+	if ! comm -13 "${dir}/plain.sorted" "${dir}/deprecated.sorted" | grep -q .; then
+		echo "list: note: no deprecated events on this system"
+	fi
+
+	echo "Check perf list options [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -387,6 +454,7 @@ test_buildid_list_hits
 test_buildid_list_kernel_maps
 test_inject_build_ids
 test_inject_known_build_ids
+test_list_options
 
 cleanup
 exit ${err}
-- 
2.56.0


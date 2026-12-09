Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855356;
	b=QQ0Jyz2Y2VYGjc91BU5ItftpmChYs3+pkvumoWigRPxLSoxWTORlG9+bBQPkibuPQab4
	 7BSCspkCbHkvZjFpDYNNSecIG93gtdDmCGRs1KVxpltflkrh+95aAHiPuC0ooGtvsgrzL
	 BWbUJeD3YndoFWRqIgjYv1ZsPOkL/2GHJoPrE8tA9tf1HDDR9rP3ZyXmPZUDC3Sb+Wz3r
	 1l/27owDLTLH56uMuLOFWwbtRIcSMIWdshhEjdlMo0jlMRmHOKTObYZ96WWWiZ/apnhwj
	 7J9W8dO0E40b0QhOUr9z3iKJymUz25vR3loWkSkI7N51QQAZ1CBXWVdfq7Z04iLbMcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CiLE/DGiHMrMPiWb/+ga4Jhe7KeQf/8sSV0TCZOy1ns=;
	b=GBRzEd8IFY0BgpGsR8BrGaTuqhNAYLiOU7KnL9MjnS4VM2VuHqrx2YlKMy59oTIhm/Wp
	 pCSkzxx56eYE679Pm6gIGHj/nDhFpgmuNToj0Jex/iGXExFV2Xl1gdImMFFRKvMGENip1
	 KryNc9iH99nZJCwfGi3EYU/mS0Jy1QzLhO8POwLpPOV7+4mDxYXojMrXONsgiJ/7/8e4o
	 ghLOgRM3cjmLBzKwgjEDhM3aRu5SSqWPZSsZfhnJWl2YWnbVeHiHN2lS7p3wZGqCph6U/
	 4N1DFpYAj41PQNvC5bBB2UQr02wmIIvTcLLYJsp5sevpKIWdzzaiCA7qfK/qlb6dwJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpnyBZD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AF6606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpnyBZD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC9C1F00936;
	Wed,  9 Dec 2026 22:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855356;
	bh=CiLE/DGiHMrMPiWb/+ga4Jhe7KeQf/8sSV0TCZOy1ns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lpnyBZD5z7GQHSUjZHlDsAmZSoM7SKEshMLNqZou7vLJHQmCZXLRKjeK42+guJLap
	 0M8afsKdJxSgJXQXBrbfYPGZA3XogudaBJGiZ0SYHZdkEhWzY2R8aYs8ld7EtpuGYF
	 /Cg9457AQ+yn6Vy05tlDr/cF0RmwP3BA1JrMCZ0UY7vxbwCiwDCgOdAp1ezmbMZbzX
	 DGVlUgUxF93AiPwqH2+W3TO5tE8wVAygAE34tXPdfbE8nraySDRkcNZZ/RZYJ+SfER
	 1bz4hNqnfCIaf2EnZi/phY5ebwz7ElrPAnlJRHnqEbFIBUon4IbaPR9m9SlwWQSNkZ
	 6QaXY7WtyfLpQ==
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
Subject: [PATCH v2 8/8] perf tests data: Check perf list options
Date: Wed,  9 Dec 2026 19:28:38 -0300
Message-ID: <20261209222838.8086-9-acme@kernel.org>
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

Verify that --unit restricts the listing to the events of one PMU, that
--details prints event encodings the default listing omits, and that
--deprecated is a superset of the default listing.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 71 +++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index bc179a97b1ac2a00..1c0e4bd1e95e69f9 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -371,6 +371,76 @@ test_inject_known_build_ids() {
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
+	if ! perf list --no-desc > "${plain}" 2>/dev/null || [ ! -s "${plain}" ]; then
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
+	# Both listings run with --no-desc: descriptions embed live sensor
+	# readings (hwmon), which can change between the two runs and make
+	# the comparison below flake.
+	perf list --no-desc --deprecated > "${deprecated}" 2>/dev/null ||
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
@@ -422,6 +492,7 @@ test_buildid_list_hits
 test_buildid_list_kernel_maps
 test_inject_build_ids
 test_inject_known_build_ids
+test_list_options
 
 cleanup
 exit ${err}
-- 
2.56.0


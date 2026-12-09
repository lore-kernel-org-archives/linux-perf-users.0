Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855346;
	b=xYGWcuNpGofm43YTTzIUadcbpD1whXX2OeOsdieKGn77g2xRYjzo6FdJ9ZQggM1Igh/s
	 q8Bj6WCfUZQRbWSW5a8O89eR5CH6CSpsw9C0cCxCNo/nDdqM5KhNoOejlOsHly5KDO4wX
	 6qnUrolAe0s3NAlaBjCqa3r2fUDReS1xL+WuyTeWiYlENazU6YuArwbV6uUHEU5/AW0fU
	 8frMKXj0+ZvGelwYaF5KPLXJl6zpVlWjukHRIrr27CpKMETCQuYNQ/A9s2hdOH68Xnbp3
	 Nw2PYBpDXMfxtevootZPiNzIFT2nU+6n8m1KM1PkntwwJ3IuWECRvhWyq/QaqL4ytWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+CSZs7oM842LwQGgRY3Qs2ajUgj5RTqBoNx/EQ7sXng=;
	b=XWf+Eh4bH1zdqgGA+FFubv9Tn9dP3+iv5D02i5xtBHK4zp3lYTDQprMwBVVdot5N62C7
	 VPvzPzn1iuAaJbPy7FO3hTSwQEGlZ6B1m4iZyUYt7sUGG/WboTo4TMFJqYDQOZdj4oDRs
	 kWlJaIHEsdC5m7yGbreCM+k+vJ/QLTMbdMgp2gMPb8qTuQB0ikg4rKwOKLqXssVcJ2idk
	 ONiKGMriuigstcLQPfrxepuXpa4zaUwACMwMm58wemGydfZuSfqcxdB54EBbP1clqI7ac
	 WH2r0ltbYcNQ2wEzEwLTK9nVhAsBCLFoPf77jK2PcXlhyKVMMIJ4fr5erVGxCVAMTWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq7q4IOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D124606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq7q4IOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF1B1F0092B;
	Wed,  9 Dec 2026 22:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855346;
	bh=+CSZs7oM842LwQGgRY3Qs2ajUgj5RTqBoNx/EQ7sXng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pq7q4IODRZBJOxyeOLU0S1N8pO/rCw1r1ZsyfnHyG3h8fP5c1HM1KUsNdeglhFbTa
	 u+Um6/7xeJLKtKCPtRzTHRaA28HxqQGZqi3qchbBuwYC5SCRTIznei3IBu2Yowwadu
	 13G0xxo8lJJdh5zjm+FT+GVusI1V4pxT7FJmQTuWJo9Gi+praKstjhjvccQIqEadSy
	 rV6TXp/2VpZZDAzRHzcpOEwxXGwCEULqmBvGoDkhIIvZBVcbIbnvNFUMDmp/rlagyc
	 kFAaKqRyVodumgei0ObmRrPg5BL95cj3G58d3S3C2qfQAzcVMmpPueryjHWWXtyXXE
	 kNMqmB+qRZ8lQ==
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
Subject: [PATCH v2 5/8] perf tests data: List kernel map build ids
Date: Wed,  9 Dec 2026 19:28:35 -0300
Message-ID: <20261209222838.8086-6-acme@kernel.org>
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

Run perf buildid-list --kernel-maps and assert that every line carries
two address columns and either a bracketed kernel or module name or the
file path of a module found under /lib/modules, that no other path is
listed, and that the [kernel.kallsyms] build id matches
perf buildid-list -k.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 47 +++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 550670eaaf77214c..2336de3bfcfe581d 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -209,6 +209,52 @@ test_buildid_list_hits() {
 	echo "Check buildid-list --with-hits filtering [Success]"
 }
 
+test_buildid_list_kernel_maps() {
+	echo "Check buildid-list --kernel-maps"
+	local dir="${workdir}/kmaps"
+	local list="${dir}/maps.txt"
+	local kernel_id sys_id
+
+	mkdir -p "${dir}" || { fail "kmaps: cannot create ${dir}"; return; }
+
+	if ! perf buildid-list --kernel-maps > "${list}" 2>/dev/null ||
+	   [ ! -s "${list}" ]; then
+		fail "kmaps: perf buildid-list --kernel-maps printed no maps"
+		return
+	fi
+
+	# The build id of the [kernel.kallsyms] row of the listing.
+	kernel_id=$(awk '$NF == "[kernel.kallsyms]" { print $1 }' "${list}")
+	if [ -z "${kernel_id}" ]; then
+		fail "kmaps: [kernel.kallsyms] is not listed"
+		return
+	fi
+
+	# Kernel map lines carry two address columns and a bracketed name,
+	# except for modules whose file is found under /lib/modules, which
+	# are printed with the file path.
+	if grep -vEq '^([0-9a-f]{40})?[[:space:]]+[0-9a-f]+[[:space:]]+[0-9a-f]+[[:space:]]+(\[[^]]+\]|/[^[:space:]]+)$' "${list}"; then
+		fail "kmaps: unexpected line format"
+		head -5 "${list}"
+		return
+	fi
+
+	# Paths name kernel module files; anything else would be a
+	# userspace DSO.
+	if grep '/' "${list}" | grep -qvE '/(usr/)?lib/modules/'; then
+		fail "kmaps: a userspace path was listed"
+		return
+	fi
+
+	sys_id=$(perf buildid-list -k 2>/dev/null)
+	if [ -n "${sys_id}" ] && [ "${kernel_id}" != "${sys_id}" ]; then
+		fail "kmaps: ${kernel_id} does not match the kernel build id ${sys_id}"
+		return
+	fi
+
+	echo "Check buildid-list --kernel-maps [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -257,6 +303,7 @@ test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
+test_buildid_list_kernel_maps
 
 cleanup
 exit ${err}
-- 
2.56.0


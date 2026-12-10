Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922322;
	b=5i/5WGbc61h13+0unbfQE+gvzVaA6EdROQt00Ika/rmk28OEjGU34FQHiA0R6LwWiLpl
	 BPLfb5r1YKk0jNx5nm0iNKW7JpspmWgvXKVJG0ZgiZAeFRDl1ateF5yXPqNkiR4e7Fy4o
	 Lfgu5nYphyny7Ag81+ruxbXZG3jxa60AWfBDSeBIFUHx+WkTPsaVdWEYy9BaIewOHGf8E
	 G0+0pYkzDrDlTZ1GmxuUwnS7FOcltHqYHRCxPQleeaadoKiLoJ87l8A+FcexKZG2YfrQ1
	 1iVAcwf4mzosLwtfiaPK8ShI84+/Gg1ZyPwX6j/0suF25/0uFuNsvZUqvxyGgxQJRiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dGThzgTWZdCYN5p3gLkpKUKDGVRo16MCMMrIynQtNwc=;
	b=gQstQKRgyucghvfcMXYh5ZWKZW0LUfftFIqagxAUKyQQsyTL3BRAc3VxnxhpFo89mx4g
	 5niF8F9bppwQJML2K4Sr2ihzUPwIT+OnMMaBxp8qa5Xc+sFXDVuExzzurN+QChLqgefxm
	 K8BvUsOuab6iy5YFM9GjYXVlKgMiVp++/rabo46MrfGfSqeE88536q9XD9Yz/cdzRp3xP
	 Xc7QAG4YFgEZTA+3Xd96dSNsLNvYxokMu0Kh31VcrA63I1sHblO92+1lC8sKbD5Wgcwip
	 ZypweVtr9qBUIXHHytxcGy8XOfUPPWHKB4uFu2oRTxtMdg74XpnFgx/frdxfB5YJr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWLTh9d7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9660D606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWLTh9d7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC271F0092B;
	Thu, 10 Dec 2026 17:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922322;
	bh=dGThzgTWZdCYN5p3gLkpKUKDGVRo16MCMMrIynQtNwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OWLTh9d7mYZcq5HltpGoqDu0ySC3bOyIbfvfjPDMzsAeWkVCWMxexYW1Sc+b8mftM
	 zTh4kEvjhY2rrb//Z4hT/292jNBRd4TqZLoIY0UHUgn+HMwmbnb+Q7JElsw7TLt0RQ
	 YpxWPUz+39MzUi85+M7o+umoHbXkIXee1Z6aNMGnp6C9gZ6BX/gm/QaSmNawW1sXeF
	 KsGHSn2MQAVgV97P6XubsyN1R4olTtcYrALc5e8ehHt2Hoxst0ek7c+Gr09OMKBBlm
	 J4b44hu8N0KEgd/VJ1S7JXq2zWJ8cMDlAEPuWQO6kZos0xWSqaNNeI0nJ1pEbekQK4
	 mgvQmAoHSrd8Q==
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
Subject: [PATCH v3 6/9] perf tests data: List kernel map build ids
Date: Thu, 10 Dec 2026 14:04:46 -0300
Message-ID: <20261210170449.13260-7-acme@kernel.org>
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

Run perf buildid-list --kernel-maps and assert that every line carries
two address columns and either a bracketed kernel or module name or the
file path of a module found under /lib/modules, that no other path is
listed, and that the [kernel.kallsyms] build id matches
perf buildid-list -k.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 47 +++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index f0c7cef3a5c0bf17..8c4a34bd18b43d4e 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -251,6 +251,52 @@ test_buildid_list_hits() {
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
@@ -299,6 +345,7 @@ test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
+test_buildid_list_kernel_maps
 
 cleanup
 exit ${err}
-- 
2.56.0


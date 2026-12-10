Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924425;
	b=2dZ285EBt0GuEr8d+GgHFDtJhn2k4k5MWBBZLY2CGByuQkeQWuJkts5IweRCPYQb+m2g
	 9pi2ENvOxlFgbpJS8iC8lMKAxzVmc5WZfB3/DLLuki7Uh1b11l3ymxbx1ZzT6gMGOi1kt
	 +rlzZW1zUbsFoNhXj75Uxowxps3qNqCe+K2Ptqnh3n7qCuDmuOcXrFMCZYSaaTWwlG6nA
	 j6fPHiaJPUcELZDyg3GQtrQb1J/f5BGjWkl31/9tfO4ZNSSgrTXCpH3GZ66jZPgoGRe3b
	 4jPJNPluHKB8ojp9/oFQN3pEhmNYxZd6/PKsoJ2FiGKV3dfrWDa10YQojviRxLjA0Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FUWfObDxyJ2EPZJQhX0zP8C7MB8SsWDVlrsVh3tI9Uo=;
	b=DSAXGRUKG9q8joqIAs/OQzON9Jg8U4d91B0Tkomkv1/mAmrLjNBr9uwKo3k7Gk0snTkV
	 63Z4mQWFCd63VidpucALqY+q4iPNxMa8lJjS07ESAmeveChCT4V6+AZFCVXb5zJvC6AEy
	 T0q6OII9rEF4HOWBqmvbsLp4NFI+U7iqjkksvsAlYYH2ULPx0GUQYZdbxvAuVKMRoVNVq
	 w4DNNyOmw349kjy04j2g+v/UcHKA/BJ2g3dsQMp4KCnZtwlG5sjOFHwT8mOWpKdNiE5ka
	 vkyQbelTcrp29fkviZEmXYtr7JIBoglUm0tWV54hCL1RNfvRFSTTxkI8KBs3YIf7Z2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbNzrk9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB7D606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbNzrk9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8D11F00A10;
	Thu, 10 Dec 2026 17:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924425;
	bh=FUWfObDxyJ2EPZJQhX0zP8C7MB8SsWDVlrsVh3tI9Uo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XbNzrk9KqOhJHSOUZ/vrdGRQFkfz2G4tliYsdkjQOrgR9YukV1LzqFQQbl7R0TjOd
	 3AxXRdtZ1YX4uXcfXIGOi1zbbRxcOgtFPSJ67I62LOjC1EaYfIzzfdhOti2qUcdV7K
	 QUfmQ9YX4vqhYQnSklTxu5RPgXe2q5SITe4l22Hr5rwl5ZanCIqT4itOjBY0IheIlA
	 aDtpNc/aEixhNny1d4+h88u285l+qlw+b0Q8rAVQHJRWXNCAkDG+XpFk93qTsH3g2z
	 i87Yv0RyvRG6ucVj91X5J4C0vu9TngRlCPsnrk6Ka/wrLQ6z/WPLkMJdIQyqt+JieZ
	 PfdkZuCm7lkSQ==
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
Subject: [PATCH v4 6/9] perf tests data: List kernel map build ids
Date: Thu, 10 Dec 2026 14:39:46 -0300
Message-ID: <20261210173949.23322-7-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210173949.23322-1-acme@kernel.org>
References: <20261210173949.23322-1-acme@kernel.org>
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
index cbf5b69c90a63260..3400883ff89e66ee 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -246,6 +246,52 @@ test_buildid_list_hits() {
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
@@ -294,6 +340,7 @@ test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
+test_buildid_list_kernel_maps
 
 cleanup
 exit ${err}
-- 
2.56.0


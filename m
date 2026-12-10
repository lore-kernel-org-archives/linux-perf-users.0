Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922308;
	b=aa3zOS3+Viod/xJGhpRygYiN3shqH/UOU7sekdme03o/WrEaAaHkU1lfWOit5pVpMbz5
	 2uQeY4VD3/VsGvaaJQgm3gam00zqtll/gdbfeWNCthY8FY40t/E30MKHxsGYedvJYoB46
	 nzhkNfNW9QQgmJ9ZBEMv9D7sNLNmxxWbNKAF4CKQowynXAKoov6puDpUUCus30ekkRzFA
	 cwO7DsPteKsMBec8w4NBRlNbhXvL0k/vVAR+MYSmZHvAmiUTTXDhm2emm8XjwtvoNx1JJ
	 K7WOrfBSlsYaXRCVpKG+VYYlAIkHqVqZvegxWy2T2Pr9G2fCLBtdOViunSwU0tHS8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xEl+loTRMEEnPpq8YqFNE+Qjy76zkMLCPmhUARorNMY=;
	b=nRXUqyay5HKRL1PY82jAB8FBlyYmHvg1gWMSY+5oPX5TevfFxCGB3klZK1moCY+E7xm+
	 XFuTOajUH5jMF5m7eGO+8Z2qsDKlGyhOcnMfio7C/qAmOys6eI/MuxToXbfM9A1VEHYU0
	 u6Ih0ZhuTtSy0FjFo5/pof0/VUzuPV8XlZ/B9z4hEQZ1jdGa4Fr0+2zAchcDLX0gK66ZZ
	 kMSXOJOSTrGn+dN7AhMhMirXIjhjrs0/EqhGpU8hv8GU3Cxm6rXiSoHulqRWSrQJI/BGs
	 twl+/4OIxb4D22nuLBR/Cp+sFICR+ZBt/Vhhh0LsafDuTcsUX6Ii7w0mSpgd05FbCTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gcWkT/kf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F95606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcWkT/kf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C8F1F0092B;
	Thu, 10 Dec 2026 17:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922307;
	bh=xEl+loTRMEEnPpq8YqFNE+Qjy76zkMLCPmhUARorNMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gcWkT/kfPPu1SS3Au5fsH267XB0WSX3CN4Z1roBgX5ZGLV1Lzb7kZnwIFD//xzOWO
	 jvdkZMHdA0JkAEAUAcUo7jZm7ZNp3X6gxg8KC2WBP51mt3U+o7s+sOdwexmLPxgDQh
	 eOD3KTNJg+TcEcYlgysj6TWascnnbe4euB3XKyTy2Sd8Vq4cYbSqP5c5Eho/E1cqUh
	 /4tXpz8x4vlmEmggqPqpTlaYTx+o7Ufg/2jEybTgXzCob0DmNAK27JlxCZpXvXEJnQ
	 haThdWHuleES1NzodZY/kkYPwODP91rnzM9xBh35smxBH3v8d92cC1rjGVbQAryKsW
	 9DS1bFXCMWvug==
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
Subject: [PATCH v3 2/9] perf tests data: Archive a userspace workload recording
Date: Thu, 10 Dec 2026 14:04:42 -0300
Message-ID: <20261210170449.13260-3-acme@kernel.org>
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

Record a userspace workload with a private build-id cache and run perf
archive.  Assert that the resulting tarball lists the workload's build-id
path.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 110 ++++++++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
new file mode 100755
index 0000000000000000..a4778852bc443f8d
--- /dev/null
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -0,0 +1,110 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf data pipeline tests
+
+err=0
+workdir=$(mktemp -d /tmp/__perf_test.data_pipeline.XXXXXX) || exit 2
+
+cleanup() {
+	rm -rf "${workdir}"
+	trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+	echo "Unexpected signal in ${FUNCNAME[1]}"
+	cleanup
+	exit 1
+}
+
+# From here on every exit, signal or failure removes ${workdir}.
+trap trap_cleanup EXIT TERM INT
+
+# Keep the build-id cache changes made by the tests out of the user's
+# ~/.debug and ~/.perfconfig.
+export HOME="${workdir}/home"
+mkdir -p "${HOME}" || { cleanup; exit 2; }
+
+fail() {
+	echo "[Fail] $*"
+	err=1
+}
+
+# Print the build id of the row whose path (the rest of the line after
+# the build id column) is $1.  Rows without a build id start with
+# spaces, and paths may contain spaces, so match on the whole rest
+# of the line instead of splitting it into fields.
+buildid_for_path() {
+	awk -v p="$1" '
+		/^ / { sub(/^[[:space:]]+/, ""); next }
+		{ id = $1; sub(/^[^[:space:]]+[[:space:]]+/, ""); if ($0 == p) print id }
+	'
+}
+
+perf_bin=$(readlink -f "$(command -v perf)") || {
+	echo "[Skip] perf not found"
+	cleanup
+	exit 2
+}
+
+# A wrapper script (Debian's /usr/bin/perf) execs a versioned binary
+# whose path, not the wrapper's, is what the build-id tables carry.
+if [ "$(head -c 4 "${perf_bin}")" != $'\x7fELF' ]; then
+	echo "[Skip] ${perf_bin} is not an ELF binary (wrapper script?)"
+	cleanup
+	exit 2
+fi
+
+if ! perf test -w noploop >/dev/null 2>&1; then
+	echo "[Skip] perf test -w noploop is not available"
+	cleanup
+	exit 2
+fi
+
+test_archive() {
+	echo "Archive a userspace workload recording"
+	local dir="${workdir}/archive"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local id
+
+	mkdir -p "${dir}" || { fail "archive: cannot create ${dir}"; return; }
+
+	if ! command -v tar >/dev/null || ! command -v bzip2 >/dev/null; then
+		echo "[Skip] archive: tar or bzip2 not installed"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" record -o "${data}" -e task-clock:u -- \
+		perf test -w noploop 2>/dev/null ||
+		{ fail "archive: perf record failed"; return; }
+
+	id=$(perf --buildid-dir "${cache}" buildid-list -i "${data}" |
+	     buildid_for_path "${perf_bin}")
+	if [ -z "${id}" ]; then
+		fail "archive: no build id for ${perf_bin} in ${data}"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" buildid-cache -a "${perf_bin}" ||
+		{ fail "archive: cannot add ${perf_bin} to the cache"; return; }
+
+	( cd "${dir}" && perf --buildid-dir "${cache}" archive d.data ) \
+		> "${dir}/archive.log" 2>&1 ||
+		{ fail "archive: perf archive failed"; return; }
+
+	[ -s "${dir}/d.data.tar.bz2" ] ||
+		{ fail "archive: d.data.tar.bz2 was not created"; return; }
+
+	if ! tar tf "${dir}/d.data.tar.bz2" > "${dir}/tar.list" 2>/dev/null ||
+	   ! grep -q "^\.build-id/${id:0:2}/${id:2}$" "${dir}/tar.list"; then
+		fail "archive: tar does not list .build-id/${id:0:2}/${id:2}"
+		return
+	fi
+
+	echo "Archive a userspace workload recording [Success]"
+}
+
+test_archive
+
+cleanup
+exit ${err}
-- 
2.56.0


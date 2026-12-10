Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937600;
	b=V4jOE/BS4JxEy8ju5jd2N8BSyKTbrevtIU9eZuZFCvHat925YLTUUUy187j55K5lCm1F
	 idUA69UHknbuv4Fdd0eU7Wx5jwnvrI5OE7KqUC/cu2+/DusfSFK8b+ARXvHM0+SBeWSRf
	 8vXEE28HRdHxKPvYVZsznFereBRRLIG75IC8tbsTN0SFtHAlvhSE6y0WlYRgpHNAj/ThP
	 q26LOOLHJ5vozpklgPLkiwfoKliFKVZ3ptJZLgo4xWZniD61AdvP+qaVYIRfN13sjeGSE
	 Cq7DKRcdp4+0gqGBBujg0xyB0vO51EfADmf5HlYXaWMDuUejcWBuIxPxLu4+SEugo8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xEl+loTRMEEnPpq8YqFNE+Qjy76zkMLCPmhUARorNMY=;
	b=wgYLXFNDxochsMCI7KTJsDVye8fWzJNJS3NxITYXkL1EDv5tBbSiWrv6epw21VJ5THw7
	 wGSOzftjZ7u6CqtEEdzW+LCCwH1PPWoXRVIy7n8nbyqTv/jask3YInxgOzM0rLA8t8lS9
	 +WKcImrbErQRxj/WG3c6CerhHaMnm9F56Zz7eu/gGXzXTtPfJBQjM5614MCWh6MVya63U
	 kavmhVRco5SPOIhqXCWH1rQfB6wUJ8n9Svfy7ILC8vDx9+Vs7oelgVVuMuCcWf/Dpn95V
	 61LjR4pRBhMDQyU6v3TrXygX/mJxYK129snmuQe7DAvM80DOapfzhgOvF+sPEqDmEMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtWWp+9I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2F0606A336;
	Thu, 10 Dec 2026 21:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtWWp+9I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EDDC1F0092B;
	Thu, 10 Dec 2026 21:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937600;
	bh=xEl+loTRMEEnPpq8YqFNE+Qjy76zkMLCPmhUARorNMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GtWWp+9IP1y6kh4KCrbMmsjpjuAMywNgqKQeEXZphoQcBUCEceI2h5fui/zv0ntgn
	 qdmrVLTtN2hwuXiDTfeTqjsXt73mj0fKi6igrGurnKaw71crP3oQPvoahnrTlxh0Br
	 9mijz+osnEphoJuNXScfUlESTLeKNGBMRBgKyqCek8CDGiNZzs8MBODXpIMbF29/fs
	 aKgpLJzKPwpr5t4/gWJkUVN44LooiKrw11YggwENUgJAUnkEJX0H/rBTg1IaXGB4Cu
	 iXnw8lwZoY+P3DJtrAzsRFm/N5179+xbsmp8CKH70KnanN/XNU4kcCMutfvjP4n3pl
	 PpqLYiVpSvO+g==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v5 2/9] perf tests data: Archive a userspace workload recording
Date: Thu, 10 Dec 2026 18:19:41 -0300
Message-ID: <20261210211948.40826-3-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211948.40826-1-acme@kernel.org>
References: <20261210211948.40826-1-acme@kernel.org>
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


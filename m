Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692672;
	b=5oI2jfbY7GV7WmvhQlDhJAV5dXNU0Q+NU+cFzRBZhtYdp9Lczrjy8Ku16jJTJw+Liy6W
	 I2q4rPsM307faZjOzxnKN170luv0MucY68PI0nhXKq/qBJIPENS1SDG03BW5fBzVYGRX5
	 J1YtECCmHwz1BUDEDPJp9t7ePkU0Oa9sXzMJP3Q60x8MAaRACwrW7FWnMHPW1CGmqL1mg
	 8/jEk4cXj2D5GFR83JmzrqpUinaG5EJYd0xxC4RYmjGHYM1gUhu9tcS5P+7x0+OIH25tp
	 PQCjdBCd+ei5XIiU/u/Ng22XZzgSQGvWD6m2vMcJerjDHnPwQTgajT07na+6Y/H+zdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VXp3j0aUV2WEepsirQ8O4F4VOOxuQnxpYzN4OESIja4=;
	b=e8wM9AdK+tBZvHrSrbAn6xXmQnGBFzV+GqT4K+t5rQoc8WQ5MeJ3IIYQ63X2SWmBdgHB
	 D/mWzPrAKVpfk53rqT7H+cJdieohBLAKONgKcCrdJpQnT1J8QkbLIy2f4THWfcBdZ4M/m
	 2/zyMQEbDubxNcLMetk6M99R7uBifBBc3WIlMjFZDHxiQ+fz5oeNUYrhz91+bccB2+pLq
	 Q5sPx6eMFIHLm/AEXi25aEw1CG4HQzhRrNNoeqotvh66JGyQJw4LzaUOXhGcqAWbpKy+p
	 VNZQyOc/LIZkuBgZawvS86qtxlENus7TV6jYysZW0mgXTdj+RIOwuhCymn/ufupkXYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Or+3Wb/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91895606A681;
	Tue,  8 Dec 2026 01:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Or+3Wb/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F5F1F00936;
	Tue,  8 Dec 2026 01:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692672;
	bh=VXp3j0aUV2WEepsirQ8O4F4VOOxuQnxpYzN4OESIja4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Or+3Wb/BH5zkWuz4tMKOpxJcWj4jZWSGUYaVdFXRVXytGOft1DDHkfvhubxw7kEZ7
	 mPT+oL/mNOYneuqC2mmBaQFtB+G5HxqhH91Dx33vmG0wlbifBmJFenC7Tu24gvrOq/
	 nwinMPS82YwwI56xY/IuUdsT5AsdlRHzaYF5iPaduxm10Q4MbffPmEK6NeL1MX/zoL
	 BYO+Sw373fy/DLTWa+WqVX5lobGgRtCmkjsCLbPtSUVA4kd4RhnI1UFiU1kIFMunvK
	 qKsA6vQTf7Pi1GhrzhHcRL+eNfOXpSgMK7K5bYFYbJk53ZmH2t2mLiIv/ycy43U4gl
	 7c/aceAwnhIXQ==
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
Subject: [PATCH v1 1/8] perf tests data: Archive a userspace workload recording
Date: Mon,  7 Dec 2026 22:17:36 -0300
Message-ID: <20261208011743.17148-2-acme@kernel.org>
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

Record a userspace workload with a private build-id cache and run perf
archive.  Assert that the resulting tarball lists the workload's build-id
path.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 89 +++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
new file mode 100755
index 0000000000000000..beaa2fe8eedde657
--- /dev/null
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -0,0 +1,89 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf data pipeline tests
+
+err=0
+workdir=$(mktemp -d /tmp/__perf_test.data_pipeline.XXXXXX) || exit 2
+
+# Keep the build-id cache changes made by the tests out of the user's
+# ~/.debug and ~/.perfconfig.
+export HOME="${workdir}/home"
+mkdir -p "${HOME}" || exit 2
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
+trap trap_cleanup EXIT TERM INT
+
+fail() {
+	echo "[Fail] $*"
+	err=1
+}
+
+perf_bin=$(readlink -f "$(command -v perf)") || {
+	echo "[Skip] perf not found"
+	cleanup
+	exit 2
+}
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
+	     awk -v p="${perf_bin}" '$2 == p { print $1 }')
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


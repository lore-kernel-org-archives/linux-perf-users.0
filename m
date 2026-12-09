Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855332;
	b=vZOc/TgeF/+1HavpjOE85vJSK3r/D07Zm+D4IzmAeMEXbvF/XteDr1/v8coTVzkRkqUG
	 YsuJuoOvjL+yZzrOehkLhGq6nxy5zZnNQqkj8aIfAKkxv54Bvmssd5pk0fPUDMUUBta1O
	 TwWr/uAkVdlmUBgBVAZe/PQr1cnxG6QWlDfWlI2FBe41ToCU3NffraYam2dDCZnixT2oH
	 wCKIfZvPhIxeI5UY3WgteE1J2B5gJP51MzUVjyGrjtl9FTnUzwr70N6X/aaaNlPdB31mg
	 IwSMLf77T6/OxV0PM0achtT5MssGqAXjlfTg2hbQwqw6LjP7HhiLYmVH7K5B2+bQ4NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tpIcX5SP3028gexDn2u+ksHuiEy1i4K1quIrNehmoG0=;
	b=JnIEk7mzj2XYgqYYHUjr3wJNognR8sAWEn6NYPh+DvM26AErO49Zn8IaOWIK6+/W+AMO
	 c2Ybck2NUIPfxmUvJbXXpax2s40vomSaL3ccL18RGJV4cj1gwkg2JLXZQP/GnJB+PGhsr
	 XHisxzRCe1tV+Osx4TffKCz4nsHlSielVDqjGnpj+Iqb/lGTubwE6TJwBMrEAJeQIGZuk
	 0lG3vfhMBtQ6y7x1z2lXwetcKbfy7hWYX/P37eMLe1xpQNa0k+We2tcZgEstBAm8GhuZZ
	 vROd8wSnuZVXvujpjYgHUB6dR4SliPM33VsZ3xWv/NSIKEWipN1iYz68xzWkIMswuCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0BgXYKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B68D606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0BgXYKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8187E1F0092B;
	Wed,  9 Dec 2026 22:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855331;
	bh=tpIcX5SP3028gexDn2u+ksHuiEy1i4K1quIrNehmoG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L0BgXYKfw4GWfWeXhQyOO/A5/7SVhUpUBiBYZ5xwPj/6hsZBigCA0gg4vpJDir9Nu
	 NLKpsqgg1XHPUtMxKbqn8o/AgecIONUqsty7qtR7gX6LB7JuiuCoXmx7dv4k/GeA8n
	 gvA8DnwI3ST+DSoiKUHgjq+v30m9od6CHryAC2onQqGnEB1npcbWaNOv+pyfcyhgqW
	 fv2QYaFobLjsMkaxBRCsqg1ehdTcTTd/pqmSPkfn8eLOKcYVv0P0WdJ1i6U4GzjyYE
	 wZSl6NydtuLfJSqVGr/BWQzda6FRnBigwGdF5qIGOWAYx8TuX8Vy8TlE7y4xVd6c57
	 KCgIZU1qEzJRw==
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
Subject: [PATCH v2 1/8] perf tests data: Archive a userspace workload recording
Date: Wed,  9 Dec 2026 19:28:31 -0300
Message-ID: <20261209222838.8086-2-acme@kernel.org>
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

Record a userspace workload with a private build-id cache and run perf
archive.  Assert that the resulting tarball lists the workload's build-id
path.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 99 +++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
new file mode 100755
index 0000000000000000..03f847f69c2e1177
--- /dev/null
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -0,0 +1,99 @@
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


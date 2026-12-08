Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692683;
	b=nbuFnrjeHT+dmUyW7U5ITTL5Y3IPVK4MhHFojG3WqG3IK+qEgnwHH51ndm98VJ38DO7e
	 eDAjZrznKd2fEz15+A4CMD6ZeYzzmQ1WdEOShLRHkMI0pD4LmAO5kPP4r+N9cXg9UPDBW
	 y+UK6SBMKACxDjF9iM4Fh9hNIi+JsvRe0U6tLtXf/0S7uPSxnio9pdoFJ+34beGfWRZ3H
	 kx9ohgMp8yMYE15Ra8OSxnYE1YmTXX+h9mHMvi5Hn3pYKPFyHocuR6bYkIC6284cVV+9W
	 2Ruj6MPiHydvc6pP+R3MQJfb03NUDDuHvGTeNvCL6Az+jsNtMEhgysl5fah5ZwDXy1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ul7TlAltVmWONOEnYWZcq2u14dpBmi00tB/wK41B6uc=;
	b=oqpaGu0L9lL6gx4CsnLJI6KdzKndwIY61Y9daCWamLGUedvz5SbsRz9EZiQjT85jwLn6
	 oBfyBtmoSPK6dPoNI0cxe8vCWcf2/lDZFjpwQZDS0nTulYwuSGI/A4TGh7aYAmHaj33ak
	 UKuNskJkqYYMl4a/iooUjoH5Gn8iw/wMtyYsUQRhsDMMgdk5wWce7F8G6aI/9JtQhH8c5
	 qWJtQ/f4x7UwhLC1yaC1m16X+hF/xBkAuLIJfk2S9nLpS5qLYJYHRQGLZ/dzYygqsRn7/
	 XZnNQOmYLExPijW9+uZZJTqCWel5WmoYRvMNODk5tYHaKwot+j61WjW+iwJGJW+T5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZw7qr4O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BA0606A336;
	Tue,  8 Dec 2026 01:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZw7qr4O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62BD1F00936;
	Tue,  8 Dec 2026 01:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692683;
	bh=Ul7TlAltVmWONOEnYWZcq2u14dpBmi00tB/wK41B6uc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZw7qr4OMX8fLs+od8yymtD6y3wB3aqP8vFg33T9CNDxLdsExXPZpCSSe5iYCurnd
	 0C+48f3iCsHQ7dKrRdS2RJpa4LaL8tfEcbdJpiaz+h3MitPf910eRqce0Vo7YXq/s2
	 MmJSluF6J3lzq/Jh+7DlQwWnELO1kGLZ9yWLIZRa9ziXLToTMBR+qtH+3Pxh7A5OLk
	 Ac0K8ZeWrH2fpQY604WDbFy2Mh/3loQhi/xFVQDq+GjpyIqk1uG8ZzR+3QrjsU6HCh
	 +vx4+tniM3st824Fkxsx7+0riA1l6XWbXfYGZB84H1xh3fsdm+IcSDoHS1luaHJCQz
	 Lgt9DFzd89vOQ==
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
Subject: [PATCH v1 5/8] perf tests data: List kernel map build ids
Date: Mon,  7 Dec 2026 22:17:40 -0300
Message-ID: <20261208011743.17148-6-acme@kernel.org>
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

Run perf buildid-list --kernel-maps and assert that every line carries two
address columns and a bracketed kernel or module name, that no userspace
path is listed, and that the [kernel.kallsyms] build id matches
perf buildid-list -k.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 11dcf30422518123..d33a42abaa2353c8 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -186,6 +186,48 @@ test_buildid_list_hits() {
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
+	# Kernel map lines carry two address columns and a bracketed name.
+	if grep -vEq '^([0-9a-f]{40})?[[:space:]]+[0-9a-f]+[[:space:]]+[0-9a-f]+[[:space:]]+\[[^]]+\]$' "${list}"; then
+		fail "kmaps: unexpected line format"
+		head -5 "${list}"
+		return
+	fi
+
+	if grep -q '/' "${list}"; then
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
@@ -234,6 +276,7 @@ test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
+test_buildid_list_kernel_maps
 
 cleanup
 exit ${err}
-- 
2.56.0


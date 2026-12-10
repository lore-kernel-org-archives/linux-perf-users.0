Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937611;
	b=vRSAQWzHMALLsNnBL5V6j6QPaaWlX5JsE9L9Fd+EcYv2lCW/6Vq6S1qkQSX/FCj+QOEN
	 /wjIkkXjSxGuN9cfGnrN8RswghtPvspGM13Lex9XY8v6UJj0xssNqNkTmB+wYPphDPMyB
	 q0y7HW2MumUsTJbOUP3O9E8h8W4nMAC3NxiiUoNaxMANLmlX6l55ESyiK9b+sOtSftsSD
	 cYcpllKk5HrQcYe7y2QfN/FhAiXe2SAfSPp7MKcUujbk92q3MyK48Tcx2Jh1eI9kqZtcT
	 /3fPDQKdI53YvI6D20TgVt5PDEnkQWnyr+8BiCGHEtBk7RNv/iwFw3jPr1DimyGOpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7xAAKuF7mSrFAZQCFXpby1kkrmtA91AOv24Eb64kxLc=;
	b=OYMFLAL/8Vckfi4G6yZpHvt2EuiwOxzRQKmx6+azz/iZJB7Row0OTegPstLAULdj1a9w
	 F9pBccRq8U7rE7mAR5g0Pi0I4sLwiFCP++khVclfTVffVVKwW3tc+FG8MarEXFy19fg5D
	 v5sTOOiDBP/ZaxDWC7iRU1P8reZwB/B/WjgL8OhL03fPfljyWoYadUcQYwum+CbaEzIxX
	 GLQ2bdBaE5goOjmbA1m6LjKO3eHiz4Caha4sLou2qL/VN+b9ArR6+a1EyLGbIWLCioRts
	 8NZfYD6kn6dBydPFOirrXXbeefqOdi6tRqriWM17XwmlH1EyYbS3Ev7iNtxOpELcuOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DS3WzGv6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCE0606A335;
	Thu, 10 Dec 2026 21:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DS3WzGv6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1B81F00A06;
	Thu, 10 Dec 2026 21:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937611;
	bh=7xAAKuF7mSrFAZQCFXpby1kkrmtA91AOv24Eb64kxLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DS3WzGv6g28/uH0nZrOO+f5Naywu1aP+yK8SNoacVGluHBtjcJqns8833YphScMsP
	 3pV41yaocy71tC1JQSNlkNDE3K/4aK8U6KdH6pt03h6h2IwoAW9K1+Olhtjh7VQy4T
	 IpeEKN3B1YvlXi5yOmEUEVWlS7qpClKNbVxE3vJAaBndXHG27LVKKUEUCVojw+WReP
	 Xqw8+z29psGke1gXvr0f+a6+Qz+nEU0s2hpWN/U/BpVIT6glLKtv9SOoimGTakT6cU
	 2yvpFkEUnkl8pEdjtFqrduvIiv3qdVvqejjkE3QBAOjCqQkpgU9Aj6H17oF61cAcin
	 SIwBbIqU9V+pw==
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
Subject: [PATCH v5 6/9] perf tests data: List kernel map build ids
Date: Thu, 10 Dec 2026 18:19:45 -0300
Message-ID: <20261210211948.40826-7-acme@kernel.org>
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
index 97e3c6ad98943a3e..bb8fbe6935511b77 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -248,6 +248,52 @@ test_buildid_list_hits() {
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
@@ -296,6 +342,7 @@ test_archive
 test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
+test_buildid_list_kernel_maps
 
 cleanup
 exit ${err}
-- 
2.56.0


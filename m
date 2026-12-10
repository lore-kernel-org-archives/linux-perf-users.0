Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924436;
	b=krGMgBeCmFF0DtyufKGTulCbX5HcUCnG7Z50MPK8M5w+s/NL01HiS1FL2BPGl2ZVfot5
	 b7YxWAEUjosDPFY4zQO0gWLmQ3dhke6eeKar9+QqwRS3kRQhXbwkFudqRloQ6rD61rBD+
	 Uk2/PL4lvVk9aWCkVISah/j0+zRslKxRE6XIVkFvHrqtOdbxZqYunVo3H8dg7Z5bJULye
	 hXeIjGK0i0PmcaOxUf4CEAG1Lb4w0xmNWYdLmaiHDQhspoN+GyFkjGdtePlIEu6l1gh4P
	 ouBbzdqFoefxQbqGsJKNdi0q4PcCLDDWoXTuiah01XLazwt7+wRW6bHJXLYskjIfKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1s/fE7c0xhKM/9VZzURP2caSsCz7fm0aYFdOn48Q9sE=;
	b=yacP5oVwoUFawusddNdubaOPQnHiD/PTJz4cFK79ms7oTK6hddDCxXj1XF4ZF53wFkix
	 LTEFj6P9AvzgZDTyivhaJkeYJLpg5S93d+vfIoD3PctVrUeJSsm0Y0pzZAMJVV5xNgJ+n
	 FuUrriTue1CzKO6vyjHWyL5mNxpXdh4cUce10bKRXhv+7/LckTMS+OMCIDWMdf8u58RmF
	 1DI8QGajrQJIJqCoketnm4Eh5PX+34YaKead8bT+jAd2qmw2M+xFToh3WVN5zHp+NhkOM
	 wtS7kEyRNyMbGOFiSa0oDVXMkweJxrMQ1cVqRkdBu3uMzJp9Ymd8Nmmdkhya/i4O6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv1+nUt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC79606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv1+nUt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8CB1F00936;
	Thu, 10 Dec 2026 17:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924435;
	bh=1s/fE7c0xhKM/9VZzURP2caSsCz7fm0aYFdOn48Q9sE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nv1+nUt8IESajug04YcpjwptpcNyt0rHab1pYEAiWWOgji1sFruVAnJCRrah/T8Yu
	 nyU/IEwONsjZges5kJcJ9N0hDULQe+NBoR8KFycXeyh6a/oWo46MSvdtmEn7TqgCas
	 o8/yxocI2ZvjOpKfKv456CMF8zzPTh9Yzux0ndiXHibkhKU0Km6neTB8Gub86UqWgQ
	 9+WUc/PiUshlUuByViXVfIuCu4Rt7nXxqHqoqyPjtELsfLoQcdH9IJZ0rwtFmRR0FS
	 TPGtqx9PaIABDIrIXM6ROR79PgcsMfj80HtJzyWnCPT6QnntyntJk4xhcUECk3lNEn
	 QGOcX2AyZwqsQ==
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
Subject: [PATCH v4 8/9] perf tests data: Override injected build ids from a list
Date: Thu, 10 Dec 2026 14:39:48 -0300
Message-ID: <20261210173949.23322-9-acme@kernel.org>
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

Record without build ids, inject a table, and learn the workload's real
build id.  Then inject again with --known-build-ids reading the mapping
from a file and assert that the synthetic id replaces the real one.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index c95c05ac32dccc4b..b66e5cd2073d2e48 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -358,6 +358,53 @@ test_inject_build_ids() {
 	echo "Inject build ids into a recording [Success]"
 }
 
+test_inject_known_build_ids() {
+	echo "Override injected build ids from a list"
+	local dir="${workdir}/known"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local plain="${dir}/plain.data"
+	local known="${dir}/known.data"
+	local list="${dir}/build-ids.txt"
+	# Use a synthetic 20 byte id, so matching it proves the mapping
+	# replaced the recorded build id even at full length.
+	local fake="0123456789abcdef0123456789abcdef01234567"
+	local real_id known_id
+
+	mkdir -p "${dir}" || { fail "known: cannot create ${dir}"; return; }
+
+	perf --buildid-dir "${cache}" record --no-buildid --no-buildid-mmap \
+		-o "${data}" -e task-clock:u -- perf test -w noploop 2>/dev/null ||
+		{ fail "known: perf record failed"; return; }
+
+	perf --buildid-dir "${cache}" inject --buildid-all -i "${data}" \
+		-o "${plain}" 2>/dev/null ||
+		{ fail "known: perf inject --buildid-all failed"; return; }
+
+	real_id=$(perf --buildid-dir "${cache}" buildid-list -i "${plain}" |
+		  buildid_for_path "${perf_bin}")
+	if [[ ! "${real_id}" =~ ^[0-9a-f]+$ ]]; then
+		fail "known: cannot resolve the real build id of ${perf_bin}"
+		return
+	fi
+
+	printf '%s %s\n' "${fake}" "${perf_bin}" > "${list}"
+
+	perf --buildid-dir "${cache}" inject --buildid-all \
+		--known-build-ids "file://${list}" -i "${data}" -o "${known}" \
+		2>/dev/null ||
+		{ fail "known: perf inject --known-build-ids failed"; return; }
+
+	known_id=$(perf --buildid-dir "${cache}" buildid-list -i "${known}" |
+		   buildid_for_path "${perf_bin}")
+	if [ "${known_id}" != "${fake}" ]; then
+		fail "known: ${perf_bin} has build id '${known_id}', not ${fake}"
+		return
+	fi
+
+	echo "Override injected build ids from a list [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -408,6 +455,7 @@ test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
 test_inject_build_ids
+test_inject_known_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


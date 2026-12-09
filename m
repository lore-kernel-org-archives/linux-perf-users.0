Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855353;
	b=mkzSxZ9D6r8OzSjP/UMUfmy0WlLgmfZHdmAbU9DNKY9I0iZItFvMSxziAb3bxoj17i58
	 9fUPQRNxfHC407UxZkOELyt22v92R2x+LRo0OuCE8ZaWyUAn5LsbY6h7gQS4czChcwi5n
	 rMCY1BX5bX2Qm1AK1KxHBrM89BsHVQCrF4GuDR1ME6+D9VgkPMY47kXx4HqIKpQQnoH4t
	 vtZ/ix5WB/3+CZCvAruvjgY/kmet6kQ1jLEnYkoSLG8gXhMJHM7/O5cNrKNnpiqdj7qEU
	 K6yVBt3uWehZHycH0aekLPFRQjRzJj1xqJAgYXEmCQkrEfJBouPgbTTh2OCGCpXyDig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vI/3ovf9FCTB9LAz9d1y7gHJriPXsWQ7+Eo1NKBxvzU=;
	b=fug4erhMGbFzUBfoGtdQFNDB3Yd5uJhWdqFPT/EoDFHX6w9iZrhHIHZxXc7pwauIITln
	 1LOJ035wVeKSjmsVP9zSeSgdTnXuzklToVgR7yjEh0C8twwmUJC+hE/f2/PaAtNxMJOWQ
	 HmJpb4i6xcduFleoJxwfmqRUakqBivNZSe4Fq/8lOZp7Zdg4Vv+RNitqxEXxfkDK7ZAGK
	 yrhpF8nNwSJNoHCvLUeTjtCJWq+8Ismqx4cTg85fp+7yGVGHFO6j+k2v+UiLAxc0ejk+q
	 Mv9CqBA8Q3ZJMqltw9ih7ApeZz66wNRu7kp0gwL/I8gYWMyVqxaMPT+9CGzcO44GrcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMq53Ekr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDCD606A32E
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMq53Ekr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177BC1F0092B;
	Wed,  9 Dec 2026 22:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855353;
	bh=vI/3ovf9FCTB9LAz9d1y7gHJriPXsWQ7+Eo1NKBxvzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oMq53Ekr9Op/Sn8sY/5YkU7YUdDuk4EttWYBGowoHq97n0hm0vXltbQx/voT0/jkS
	 FPpoTHNfkG05/0W+kwwapAixFwMr0LBfhcLqz0oEL0/PyLHQy0KXhrVy6Gd1MDdfE5
	 e70dWn5E4CzFPwF2kyAFNVmo3pUg1b3iMUvn244lUJaGqzPWhNguWMW3YYk+tBZFNu
	 umBLZt0qkwqmFXQx3o1URkZTQK6TVqWSAqQhNuiD0VaIvHAqE8Ip2tBPPqdcMQt67b
	 FZOxaavY51ybwogPY1QLJ3b3tiHTAJtZ7Poe44b+6J4MDePwyShTUMyAnWxB4E1Kp7
	 anpODPYf8euUg==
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
Subject: [PATCH v2 7/8] perf tests data: Override injected build ids from a list
Date: Wed,  9 Dec 2026 19:28:37 -0300
Message-ID: <20261209222838.8086-8-acme@kernel.org>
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

Record without build ids, inject a table, and learn the workload's real
build id.  Then inject again with --known-build-ids reading the mapping
from a file and assert that the synthetic id replaces the real one.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 7b3494bcdcfb5e40..bc179a97b1ac2a00 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -322,6 +322,55 @@ test_inject_build_ids() {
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
+	# Use a 10 byte id: --known-build-ids truncates longer ids to 10
+	# bytes (d9f2ecbc5e47fca7 clamps the hex character count against
+	# the byte array).  Matching it proves the mapping replaced the
+	# recorded 20 byte build id.
+	local fake="0123456789abcdef0123"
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
+		  awk -v p="${perf_bin}" '$2 == p { print $1 }')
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
+		   awk -v p="${perf_bin}" '$2 == p { print $1 }')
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
@@ -372,6 +421,7 @@ test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
 test_inject_build_ids
+test_inject_known_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


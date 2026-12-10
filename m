Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924429;
	b=gaKAhGQ2pKXKq+rALZM407LsjxXPpOhKXr4eLOXHoUkKLea4r59+LsBuzxHHzlNDVIr2
	 Djd2hgrbuD9ENsofnZemhPKgljJCX44Fa9s6ft+oy07d84v77zMc+MHLkC99uXH6ZFqdv
	 iKi1h4l5RghdOLp2lhbTzUcx9byofUaeY6aUXayYoNF6W0UEtxYwNMcUWirAN7FqOajcS
	 k35degQGzLsWcdG1uiufp5BGfdz2UTImgrfyHvS9GO97+HQcqZrZnE04B3ljANWRKyNT6
	 9RR8F5AzUVkusi++Oat00J24WFnmHTKUUekcujIEY5L33w+JF+WfybhrC45wypXqd8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iZROHbIlV+o/wUW0ZbGT+b1TAunfaERz95RSBTcFymw=;
	b=Oi/WrDjoRG5eax7mexTjYDeqIZJXSYwMzFY5UJon0XEDYyzw2pfqDTgmsESNR5i7u/tw
	 lxYDW6CqWcForI3LhcQuhTd0hIUv+eACS6CbjcRz7Ptu5+ex21oXmo8kFhnhDM3Ue5KNr
	 bmkGvNLKyf137OmDCb9GtZb6kLlsattWzBp0YwACw7/GYvQG5aEbvQMIvQ5S7SdtKr89A
	 i7RGRuGYriI+c09G8vryrFC19kZCL3hnFmIdAejpB9GPbook1AyW/kFLaflQC2AV65Kvi
	 l7MS5NntpXWURH+TcS5LM531AQFSOEju7Zb2BSdOTy+7KQV2L45Klzay6SEfg+apoQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYvdiqed;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00FC606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYvdiqed
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E121F0092B;
	Thu, 10 Dec 2026 17:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924428;
	bh=iZROHbIlV+o/wUW0ZbGT+b1TAunfaERz95RSBTcFymw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JYvdiqedsBIiw8bVxBhD7HOd58v5+ny3PBAYik6TjjoXXYA+vU5ouLtEKdy9ar8CN
	 r0ianogazo4RPIFYiG6hOq25KuuCEmG9k+uw6Clnipt9FtJFHdif5MCnw617opPi7p
	 Qe1R0mUrTtfgRy2Q7bU/AGoN+CmmUVpf0XtNzJuY7Z6Yes5c/l80H2tJtrMRHBcSAy
	 9zOlCyS6InKaLA/asOpWUumu6r6AvU3CWXKnxRe7gPh+OdiN5MYmgBQ/HCFtP+GQcF
	 HlOQXXmBO4bzAX/OIjLGrYtmJ9DuPVpyZCUIaKCpISZRAseRgUKnH2PkMVCqkk36Y0
	 VhBYBpm48xH2g==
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
Subject: [PATCH v4 7/9] perf tests data: Inject build ids into a recording
Date: Thu, 10 Dec 2026 14:39:47 -0300
Message-ID: <20261210173949.23322-8-acme@kernel.org>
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

Record with --no-buildid --no-buildid-mmap so nothing in the file carries
a build id, then run perf inject -b.  Assert that the output has a build-id
table and that the workload's injected id matches the one in its ELF notes.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_pipeline.sh | 67 +++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/shell/data_pipeline.sh
index 3400883ff89e66ee..c95c05ac32dccc4b 100755
--- a/tools/perf/tests/shell/data_pipeline.sh
+++ b/tools/perf/tests/shell/data_pipeline.sh
@@ -292,6 +292,72 @@ test_buildid_list_kernel_maps() {
 	echo "Check buildid-list --kernel-maps [Success]"
 }
 
+test_inject_build_ids() {
+	echo "Inject build ids into a recording"
+	local dir="${workdir}/inject"
+	local cache="${dir}/cache"
+	local data="${dir}/d.data"
+	local inj="${dir}/inj.data"
+	local header in_id out_id real_id
+
+	mkdir -p "${dir}" || { fail "inject: cannot create ${dir}"; return; }
+
+	perf --buildid-dir "${cache}" record --no-buildid --no-buildid-mmap \
+		-o "${data}" -e task-clock:u -- perf test -w noploop 2>/dev/null ||
+		{ fail "inject: perf record failed"; return; }
+
+	header=$(perf report --header-only -i "${data}" 2>/dev/null) ||
+		{ fail "inject: perf report --header-only failed"; return; }
+	if ! printf '%s\n' "${header}" | grep -q 'missing features:.*BUILD_ID'; then
+		fail "inject: the recording unexpectedly has a build-id table"
+		return
+	fi
+
+	# The recording has no build id table, so its listing has the
+	# perf binary with an empty id column: listed, but with no id.
+	perf --buildid-dir "${cache}" buildid-list -i "${data}" \
+		> "${dir}/in.txt" ||
+		{ fail "inject: perf buildid-list failed"; return; }
+	has_path "${dir}/in.txt" "${perf_bin}" ||
+		{ fail "inject: ${perf_bin} is not listed in the recording"; return; }
+	in_id=$(buildid_for_path "${perf_bin}" < "${dir}/in.txt")
+	if [[ "${in_id}" =~ ^[0-9a-f]+$ ]]; then
+		fail "inject: ${perf_bin} already has a build id in the recording"
+		return
+	fi
+
+	perf --buildid-dir "${cache}" inject -b -i "${data}" -o "${inj}" \
+		2>/dev/null ||
+		{ fail "inject: perf inject -b failed"; return; }
+
+	out_id=$(perf --buildid-dir "${cache}" buildid-list -i "${inj}" |
+		 buildid_for_path "${perf_bin}")
+	if [[ ! "${out_id}" =~ ^[0-9a-f]+$ ]]; then
+		fail "inject: ${perf_bin} has no build id in the output"
+		return
+	fi
+
+	header=$(perf report --header-only -i "${inj}" 2>/dev/null) ||
+		{ fail "inject: perf report --header-only failed"; return; }
+	if printf '%s\n' "${header}" | grep -q 'missing features:.*BUILD_ID'; then
+		fail "inject: the output has no build-id table"
+		return
+	fi
+
+	if command -v readelf >/dev/null; then
+		real_id=$(LC_ALL=C readelf -n "${perf_bin}" 2>/dev/null |
+			  awk '/Build ID:/ { print $3 }')
+		# perf reads at most BUILD_ID_SIZE (20) bytes of the note,
+		# so a longer id is truncated to 40 hex chars in the tables.
+		if [ -n "${real_id}" ] && [ "${out_id}" != "${real_id:0:40}" ]; then
+			fail "inject: ${out_id} does not match ${real_id}"
+			return
+		fi
+	fi
+
+	echo "Inject build ids into a recording [Success]"
+}
+
 test_archive() {
 	echo "Archive a userspace workload recording"
 	local dir="${workdir}/archive"
@@ -341,6 +407,7 @@ test_buildid_cache_missing
 test_buildid_cache_purge_all
 test_buildid_list_hits
 test_buildid_list_kernel_maps
+test_inject_build_ids
 
 cleanup
 exit ${err}
-- 
2.56.0


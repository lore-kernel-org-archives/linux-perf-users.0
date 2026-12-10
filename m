Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937620;
	b=k+dgn9h0Qa/84xXPopPV4BlrQs8LC8YWa/0chYYJ0boQfmf5gHQLk+b3VyHzPmMIStyr
	 ab1n1Eq/TLmW9fdBgZ8+6mTcwjSqJO2WwgUF1fdwQayeVSrtxR++zk1Snzzk+SQZwNu92
	 8m/V52lAWuydupKsYTxjHqqxQouJTn+w7GpPx9tCY5e1Wj/wqEJ88yrh1S9RZTHWsHs6C
	 cdc4KYln3dqog7rs+SdU7DrdCIVLPA91UHuGEd/L63Iwb34Vq0OmB3jBPoxcpbRyQGCIH
	 FL/OpimFVHnIJo1Mea/edKXnINdhyIqrWd2zfQDG30jeP0+wQ2cG4SKppRKqcSSHkmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c9VDW5cirQqhDFKS7tiY5UnVA3U2WP7Qg/buigfczWE=;
	b=g2LnVTLNN2mtyY3TY9KpQIq2fuJ9F03lhVxvUob8ua9g/a9I1tu8xOEBnxc0oUjrzrIH
	 N3q7J7M55EZGj7klpP3DfAIwv/u6gbd3b9yZaqe32XZ94FX90K+ElCx36b0+BUFRaC/ia
	 i+Tlf9mXiqoFYanROJguE+aEw9H5OPMo0Lg6em9WHGD/TwcOOxrYPpaJH1j4cpexn3fv2
	 VmjF8Yd3IKURvKStTYuY568NQeTowNFEtibtw9acJPWhTbFwrqrSezzL8FcM+6r8oduru
	 7dS6s/1c5PPf47E9NTpGGBFTIqPoa3PxIy7g0+zZX5nLqgqsTb9ddPguB+Huf4vyssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2oFxHoC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8E4606A687;
	Thu, 10 Dec 2026 21:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2oFxHoC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEFF51F00A13;
	Thu, 10 Dec 2026 21:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937620;
	bh=c9VDW5cirQqhDFKS7tiY5UnVA3U2WP7Qg/buigfczWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k2oFxHoCFzuPGY5IjwNH9ron5RehaOEwTg6u9CKIadSZggn8KBTN74fylMVMLcsUV
	 DUYF4RTdP8+K3qC7dXnIHtqr1PE5wueuzDX3ZJAtHKNMRIQHqcfg6uZKQIrme1BokT
	 1UTHtCgtCyUqaP5ObmShgDrDssdC8X27pjerbh2xCmDO9LLpT0WSyPxDyrHg1z/Wsj
	 VLP4/NlYNSrR43TpYT8N7DzGo9GJ/4ug4hIj2f83uxvFedQSq8jV8BAqxiw1oY3ruB
	 nfsXPAbXg0El36Jj3gjHtpPUrw3L54yik4jRQsZbwon4Bjob74oT8Cdq3E1QSgqhAT
	 k6PXucoLDq8Pw==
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
Subject: [PATCH v5 9/9] perf tests: Check perf list options
Date: Thu, 10 Dec 2026 18:19:48 -0300
Message-ID: <20261210211948.40826-10-acme@kernel.org>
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

Verify that --unit restricts the listing to the events of one PMU, that
--details prints event encodings the default listing omits, and that
--deprecated is a superset of the default listing.

Capture the plain listing, the deprecated listing and the plain
listing again back to back, and require only the lines present in
both plain captures to appear in the deprecated listing, so a
tracepoint or DRM client that appears or disappears between the
captures is not reported as lost by --deprecated.  The python setup
for the JSON subtest now runs in a subshell, so only that subtest is
skipped when python is missing.  A failed capture fails the options
subtest instead of skipping it, and the script exits 2 when every
subtest skips, so the harness reports TEST_SKIP rather than a pass.

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/list.sh | 120 ++++++++++++++++++++++++++++++++-
 1 file changed, 117 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/list.sh b/tools/perf/tests/shell/list.sh
index d4a0b04154d636f0..04952a6dbb43592e 100755
--- a/tools/perf/tests/shell/list.sh
+++ b/tools/perf/tests/shell/list.sh
@@ -5,12 +5,17 @@
 set -e
 
 shelldir=$(dirname "$0")
-. "${shelldir}"/lib/setup_python.sh
 
 list_output=$(mktemp /tmp/__perf_test.list_output.json.XXXXX)
+list_options_dir=""
+nr_passed=0
+nr_skipped=0
 
 cleanup() {
   rm -f "${list_output}"
+  if [ -n "${list_options_dir}" ]; then
+    rm -rf "${list_options_dir}"
+  fi
 
   trap - EXIT TERM INT
 }
@@ -26,11 +31,120 @@ test_list_json() {
   # Generate perf list json output into list_output file.
   perf list -j -o "${list_output}"
   # Validate the json using python, redirect the json copy to /dev/null as
-  # otherwise the test may block writing to stdout.
-  $PYTHON -m json.tool "${list_output}" /dev/null
+  # otherwise the test may block writing to stdout.  The python setup
+  # exits with 2 when python is missing, so run it in a subshell: only
+  # this subtest needs python.
+  local rc=0
+  ( . "${shelldir}"/lib/setup_python.sh; $PYTHON -m json.tool "${list_output}" /dev/null ) || rc=$?
+  if [ "${rc}" -eq 2 ]; then
+    echo "[Skip] json: python not available"
+    nr_skipped=$((nr_skipped + 1))
+    return 0
+  fi
+  if [ "${rc}" -ne 0 ]; then
+    return "${rc}"
+  fi
+  nr_passed=$((nr_passed + 1))
   echo "Json output test [Success]"
 }
 
+test_list_options() {
+  echo "Check perf list options"
+  local dir="${list_options_dir}"
+  local plain unit details deprecated
+
+  if [ -z "${dir}" ]; then
+    dir=$(mktemp -d /tmp/__perf_test.list_options.XXXXXX)
+    list_options_dir="${dir}"
+  fi
+  plain="${dir}/plain.txt"
+  unit="${dir}/unit.txt"
+  details="${dir}/details.txt"
+  deprecated="${dir}/deprecated.txt"
+
+  # Capture the plain listing, the deprecated listing and the plain
+  # listing again, back to back and before the other checks: dynamic
+  # events (probe tracepoints, DRM clients) can appear or disappear
+  # while other tests run in parallel, and a plain-only line would
+  # then look like --deprecated lost events.  Only lines present in
+  # both plain captures are required in the deprecated listing, so
+  # an event that appears or disappears between the captures is not
+  # reported as lost by --deprecated.
+  if ! perf list --no-desc > "${plain}" 2>/dev/null; then
+    echo "[Fail] list: perf list failed"
+    return 1
+  fi
+  if [ ! -s "${plain}" ]; then
+    echo "[Skip] list: perf list produced no events"
+    nr_skipped=$((nr_skipped + 1))
+    return 0
+  fi
+  perf list --no-desc --deprecated > "${deprecated}" 2>/dev/null ||
+    { echo "[Fail] list: perf list --deprecated failed"; return 1; }
+  if ! perf list --no-desc > "${dir}/plain2.txt" 2>/dev/null ||
+     [ ! -s "${dir}/plain2.txt" ]; then
+    echo "[Fail] list: perf list failed"
+    return 1
+  fi
+
+  sed '/^$/d' "${plain}" | sort > "${dir}/plain.sorted"
+  sed '/^$/d' "${dir}/plain2.txt" | sort > "${dir}/plain2.sorted"
+  sed '/^$/d' "${deprecated}" | sort > "${dir}/deprecated.sorted"
+
+  comm -12 "${dir}/plain.sorted" "${dir}/plain2.sorted" > "${dir}/plain_both.sorted"
+
+  if comm -23 "${dir}/plain_both.sorted" "${dir}/deprecated.sorted" | grep -q .; then
+    echo "[Fail] list: --deprecated lost events from the default listing"
+    comm -23 "${dir}/plain_both.sorted" "${dir}/deprecated.sorted" | head -5
+    return 1
+  fi
+
+  # --unit lists a single PMU.  The software PMU is part of perf, so
+  # it is available on every architecture.
+  if ! perf list --unit software > "${unit}" 2>/dev/null; then
+    echo "[Fail] list: perf list --unit software failed"
+    return 1
+  fi
+  if ! grep -qx '  task-clock' "${unit}"; then
+    echo "[Fail] list: task-clock is not listed for the software PMU"
+    return 1
+  fi
+  if grep 'Unit: ' "${unit}" | grep -qv 'Unit: software'; then
+    echo "[Fail] list: --unit software printed an event from another unit"
+    return 1
+  fi
+
+  # --details prints the encoding used internally by each event, which
+  # the default listing does not show.  task-clock is a software event
+  # built into perf, so its encoding is seen on every architecture.
+  perf list --details > "${details}" 2>/dev/null ||
+    { echo "[Fail] list: perf list --details failed"; return 1; }
+
+  if ! grep -qx '        software/config=1/' "${details}"; then
+    echo "[Fail] list: --details did not print the task-clock encoding"
+    return 1
+  fi
+  if grep -qF '        software/config=1/' "${plain}"; then
+    echo "[Fail] list: the default listing printed event details"
+    return 1
+  fi
+  if ! grep -qx '  task-clock' "${plain}"; then
+    echo "[Fail] list: task-clock is missing from the default listing"
+    return 1
+  fi
+
+  if ! comm -13 "${dir}/plain_both.sorted" "${dir}/deprecated.sorted" | grep -q .; then
+    echo "list: note: no deprecated events on this system"
+  fi
+
+  nr_passed=$((nr_passed + 1))
+  echo "Check perf list options [Success]"
+}
+
+test_list_options
 test_list_json
 cleanup
+if [ "${nr_passed}" -eq 0 ] && [ "${nr_skipped}" -gt 0 ]; then
+  exit 2
+fi
 exit 0
-- 
2.56.0

